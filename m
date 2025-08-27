From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lib.inNixShell
Date: Wed, 27 Aug 2025 11:07:37 +0000
Message-ID: <436814.c3227767768@nixpkgs.nixlore.dev>
In-Reply-To: <436814@nixpkgs.nixlore.dev>
References: <436814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436814#issuecomment-3227767768
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to check because I don't use this feature, which I agree is bad, but `nix develop nix` still sets it, as one data point.

Is it set during evaluation as well? That would surprise me since it would invalidate existing eval caches in the flake case?!
