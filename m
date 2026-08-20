From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcvs: enable strictDeps, enable structuredAttrs
Date: Thu, 20 Aug 2026 18:30:19 +0000
Message-ID: <552768.c5360074150@nixpkgs.nixlore.dev>
In-Reply-To: <552768@nixpkgs.nixlore.dev>
References: <552768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552768#issuecomment-5360074150
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very rare usage in nixpkgs. Started testing by invalidating the hash for and running `nix-build --expr 'let pkgs = import ./. { }; in pkgs.callPackage ./pkgs/os-specific/bsd/netbsd/pkgs/source.nix { version = "9.2"; }'` which ran for ages until I accidentally killed the process. Trying one more time.

So glad I never had to use CVS in anger before... insanely slow.
