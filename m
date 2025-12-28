From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gparted: add full variant
Date: Sun, 28 Dec 2025 16:37:15 +0000
Message-ID: <474460.rc2649802480@nixpkgs.nixlore.dev>
In-Reply-To: <474460.patch.3ded57d0ce10@nixpkgs.nixlore.dev>
References: <474460@nixpkgs.nixlore.dev> <474460.patch.3ded57d0ce10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474460#discussion_r2649802480
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gparted/package.nix b/pkgs/by-name/gp/gparted/package.nix
> @@ -16,13 +16,29 @@
> [...]
>    replaceVars,
>    mtools,
> -  dosfstools,
>    xhost,
> +  dosfstools,
> +  e2fsprogs,
> +  util-linuxMinimal,
> +  withAllTools ? false,

nits: We usually put the options at the end of inputs
