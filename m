From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: add meta.downloadPage and meta.changelog
Date: Sat, 08 Aug 2026 22:15:53 +0000
Message-ID: <550619.rc3741786552@nixpkgs.nixlore.dev>
In-Reply-To: <550619.patch.700763c6ccfc@nixpkgs.nixlore.dev>
References: <550619@nixpkgs.nixlore.dev> <550619.patch.700763c6ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550619#discussion_r3741786552
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
> @@ -125,6 +125,8 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Unified Communication X library";
>      homepage = "https://www.openucx.org";
> +    downloadPage = "https://github.com/openucx/ucx";
> +    changelog = "https://github.com/openucx/ucx/releases/tag/${finalAttrs.src.tag}";

they also have https://github.com/openucx/ucx/blob/HEAD/NEWS
