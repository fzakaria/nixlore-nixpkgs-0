From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Sun, 05 Jul 2026 17:57:14 +0000
Message-ID: <537536.rc3525357622@nixpkgs.nixlore.dev>
In-Reply-To: <537536.patch.227f7176b8ac@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev> <537536.patch.227f7176b8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#discussion_r3525357622
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
>        {
>          "3.0.0" = "sha256-pymbSC6bwQQ0YCtJd3xWZiC22UEkFiKSLObSOnoQj9I=";
>          "2.2.1" = "sha256-dYRaw9DI63Nqz0IJkfQYU4y00KSfq1Xv0xZuL1G15CY=";
> +        "2.1.2" = "sha256-fhvQd/f8eaw7OA2/XoOTVOnQxSSxUvugu6VWo2nmpQ0=";

Could we keep these in order please? Otherwise no objections from the CaDiCaL side.
