From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-atlas: unstable-2023-09-22 -> 0.14.12
Date: Thu, 13 Aug 2026 17:56:31 +0000
Message-ID: <551824.rc3777830581@nixpkgs.nixlore.dev>
In-Reply-To: <551824.patch.b16c8c213f76@nixpkgs.nixlore.dev>
References: <551824@nixpkgs.nixlore.dev> <551824.patch.b16c8c213f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551824#discussion_r3777830581
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
> @@ -5,20 +5,30 @@
> [...]
>  }:
>  
> +let
> +  # Atlas needs the dep in a certain place, easier to download and and place in deps/ folder
> +  sat = fetchFromGitHub {
> +    owner = "nim-lang";
> +    repo = "sat";
> +    rev = "9d52513b3c68bfb929dbd687d4fb2836cfee6936";

please link to where this rev is specified in a comment
