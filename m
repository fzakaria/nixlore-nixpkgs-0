From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: 6.3.11.7 -> 7.0.0.11
Date: Mon, 07 Dec 2026 14:22:06 +0000
Message-ID: <598527.rc4826668984@nixpkgs.nixlore.dev>
In-Reply-To: <598527.patch.2de65dd52191@nixpkgs.nixlore.dev>
References: <598527@nixpkgs.nixlore.dev> <598527.patch.2de65dd52191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598527#discussion_r4826668984
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archisteamfarm/package.nix b/pkgs/by-name/ar/archisteamfarm/package.nix
> @@ -21,17 +21,17 @@ in
>  buildDotnetModule rec {
>    pname = "archisteamfarm";
>    # nixpkgs-update: no auto update
> -  version = "6.3.11.7";
> +  version = "7.0.1.0";

version was supposed to be `7.0.0.11`, matching PR title and description? `7.0.1.0` is a pre-release.
