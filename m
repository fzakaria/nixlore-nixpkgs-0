From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: add CPE parts
Date: Sun, 27 Sep 2026 17:27:49 +0000
Message-ID: <567438.rc4116260852@nixpkgs.nixlore.dev>
In-Reply-To: <567438.patch.62a09d5a5070@nixpkgs.nixlore.dev>
References: <567438@nixpkgs.nixlore.dev> <567438.patch.62a09d5a5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567438#discussion_r4116260852
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
> @@ -143,6 +143,7 @@ symlinkJoin {
>        maintainers
>        mainProgram
>        platforms
> +      identifiers

@LordGrimmauld and I talked about this alternative- using `identifiers` (instead of specifically `identifiers.cpeParts`) here is not ideal I think because we might unintendedly add other identifiers.
