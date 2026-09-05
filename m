From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_turbo: 3.1.4.1 -> 3.2.0
Date: Sat, 05 Sep 2026 14:03:12 +0000
Message-ID: <560100.c5552328620@nixpkgs.nixlore.dev>
In-Reply-To: <560100@nixpkgs.nixlore.dev>
References: <560100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560100#issuecomment-5552328620
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  you definitely can't set it by default across the package set or it will infrec though.

Yeah, I think that's what I did. Sorry for the noise. `nix-build --expr 'let pkgs = import ./. { }; in pkgs.libjpeg_turbo.override { enableJava = true; }'` works for me on a clean tree.
