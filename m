From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-socks: 2.8.0 -> 2.8.1
Date: Thu, 12 Mar 2026 15:03:48 +0000
Message-ID: <495522.rc2925301922@nixpkgs.nixlore.dev>
In-Reply-To: <495522.rc2925254805@nixpkgs.nixlore.dev>
References: <495522@nixpkgs.nixlore.dev> <495522.rc2925254805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495522#discussion_r2925301922
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
> @@ -43,25 +44,24 @@ buildPythonPackage rec {
>      anyio = [ anyio ];
>    };
>  
> -  doCheck = false; # requires tiny_proxy module

@szympajka run nixpkgs-review on the PR and be amazed by the relatively short test times 😄 
This is more limiting in Rust due to the build times, but Python doesn't have that because it's (mostly) interpreted
