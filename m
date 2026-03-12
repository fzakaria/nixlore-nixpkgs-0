From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-socks: 2.8.0 -> 2.8.1
Date: Thu, 12 Mar 2026 14:57:33 +0000
Message-ID: <495522.rc2925254805@nixpkgs.nixlore.dev>
In-Reply-To: <495522.patch.dc103664f968@nixpkgs.nixlore.dev>
References: <495522@nixpkgs.nixlore.dev> <495522.patch.dc103664f968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495522#discussion_r2925254805
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
> @@ -43,25 +44,24 @@ buildPythonPackage rec {
>      anyio = [ anyio ];
>    };
>  
> -  doCheck = false; # requires tiny_proxy module

Hey @bengsparks, are you sure you want to enable check? AFAIK, this instructs nix to run test suite when evaluating package? This may increase the evaluation time. 

I may be totally wrong though, but this is what I experienced with rust packages.
