From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot{,_pigeonhole}: 2.4.4 -> 2.4.5
Date: Fri, 28 Aug 2026 19:51:39 +0000
Message-ID: <557474.c5457088574@nixpkgs.nixlore.dev>
In-Reply-To: <557474@nixpkgs.nixlore.dev>
References: <557474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557474#issuecomment-5457088574
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and fwiw: the lua patch didn't apply cleanly anymore (upstream made changes to that Makefile), but it seems like `nix build --impure --expr 'let pkgs=import ./. {}; in pkgs.dovecot.override {withLua=true;}'` just works now...
