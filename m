From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] threema-desktop: 1.2.48 -> 1.2.49
Date: Sun, 25 Jan 2026 12:15:59 +0000
Message-ID: <478010.rc2725451135@nixpkgs.nixlore.dev>
In-Reply-To: <478010.patch.0f7922e6b6c7@nixpkgs.nixlore.dev>
References: <478010@nixpkgs.nixlore.dev> <478010.patch.0f7922e6b6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478010#discussion_r2725451135
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/threema-desktop/package.nix b/pkgs/by-name/th/threema-desktop/package.nix
> @@ -10,12 +10,12 @@
> [...]
> -  version = "1.2.48";
> +  version = "1.2.49";
>    electronSrc = fetchFromGitHub {
>      owner = "threema-ch";
>      repo = "threema-web-electron";
> -    tag = version;
> -    hash = "sha256-u1rzKFDrLxU/o7Oc2o/WBwbAncNWKJ9GAUBaNDPViZI=";
> +    rev = version;

I think `tag` usage is better here and shouldn't be replaced by `rev`.
