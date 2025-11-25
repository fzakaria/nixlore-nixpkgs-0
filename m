From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undollar: 1.0.0-unstable-2018-09-14 -> 0-unstable-2018-09-14
Date: Tue, 25 Nov 2025 05:37:30 +0000
Message-ID: <464739.rc2558608244@nixpkgs.nixlore.dev>
In-Reply-To: <464739.rc2558406541@nixpkgs.nixlore.dev>
References: <464739@nixpkgs.nixlore.dev> <464739.rc2558406541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464739#discussion_r2558608244
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
> @@ -3,11 +3,12 @@
> [...]
>    nodejs,
> +  nix-update-script,
>  }:
>  
>  stdenvNoCC.mkDerivation {
>    pname = "undollar";
> -  version = "1.0.0-unstable-2018-09-14";
> +  version = "0-unstable-2018-09-14";

how can I make nix-update aware of that version? it hardcodes the zero-version, so unless I can tell it to use the package.json version, I don't really care about the version changing.
