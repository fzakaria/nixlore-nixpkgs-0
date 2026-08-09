From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gersemi: 0.23.2 -> 0.28.0
Date: Sun, 09 Aug 2026 09:25:25 +0000
Message-ID: <546340.rc3743307305@nixpkgs.nixlore.dev>
In-Reply-To: <546340.rc3740941838@nixpkgs.nixlore.dev>
References: <546340@nixpkgs.nixlore.dev> <546340.rc3740941838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546340#discussion_r3743307305
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gersemi/package.nix b/pkgs/by-name/ge/gersemi/package.nix
> @@ -2,22 +2,40 @@
> [...]
> -    hash = "sha256-sXgu3KscRi/3Myg/4jarMZ4W7/CaQTmyxxbcu8/0o6Y=";
> +    hash = "sha256-92R+jSsE9icZgeNXcPyagZtL4jZNLh2EMCMofM5FFsU=";
>    };
>  
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    src = finalAttrs.src;
> +    sourceRoot = "${finalAttrs.src.name}/gersemi/rust-backend";
> +    name = "gersemi-${finalAttrs.version}";

changes applied
