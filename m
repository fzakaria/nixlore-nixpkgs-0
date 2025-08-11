From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: use of `sanitiseHeaderPathsHook` hook causes rebuilds in `installPhase` for some derivations
Date: Mon, 11 Aug 2025 14:57:42 +0000
Message-ID: <428546.c3175243932@nixpkgs.nixlore.dev>
In-Reply-To: <428546@nixpkgs.nixlore.dev>
References: <428546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428546#issuecomment-3175243932
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not had a chance to look into this too deeply, but any chance #432646 could be related to this? I understand the mechanism isn't the same (`postConfigure` in GCC wrapper vs. `sanitiseHeaderPathsHook`) but it seems like the underlying change (sanitizing store paths) and the symptom (rebuilds) is the same.
