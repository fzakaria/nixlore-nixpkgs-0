From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: use of `sanitiseHeaderPathsHook` hook causes rebuilds in `installPhase` for some derivations
Date: Tue, 29 Jul 2025 20:26:46 +0000
Message-ID: <428546.c3133954951@nixpkgs.nixlore.dev>
In-Reply-To: <428546@nixpkgs.nixlore.dev>
References: <428546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428546#issuecomment-3133954951
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this. I’m working on a fix that does this in `cc-wrapper` instead and shouldn’t break anything.
