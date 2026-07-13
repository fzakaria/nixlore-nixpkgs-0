From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bytecode: 0.17.0 -> 0.18.1
Date: Mon, 13 Jul 2026 13:01:17 +0000
Message-ID: <539040.rc3570825324@nixpkgs.nixlore.dev>
In-Reply-To: <539040.patch.5e5e22b4e8d1@nixpkgs.nixlore.dev>
References: <539040@nixpkgs.nixlore.dev> <539040.patch.5e5e22b4e8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539040#discussion_r3570825324
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
> @@ -8,14 +8,14 @@
> [...]
>    pname = "bytecode";
> -  version = "0.17.0";
> +  version = "0.18.1";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
> -    owner = "vstinner";
> +    owner = "MatthieuDartiailh";

seems to switch from a fork abck to the original repo
