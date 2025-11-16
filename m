From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: Build Failures
Date: Sun, 16 Nov 2025 23:19:07 +0000
Message-ID: <461961.c3539468821@nixpkgs.nixlore.dev>
In-Reply-To: <461961@nixpkgs.nixlore.dev>
References: <461961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461961#issuecomment-3539468821
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be dependent on your parallelism settings - see https://nix.dev/manual/nix/2.32/advanced-topics/cores-vs-jobs.html. Also see
 
* https://github.com/SCons/scons/issues/2777
* https://github.com/SCons/scons/issues/2480

There's probably nothing we can do in nixpkgs for this.
