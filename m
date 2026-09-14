From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 9router: init at 0.5.75
Date: Mon, 14 Sep 2026 11:58:25 +0000
Message-ID: <516830.rc4004889376@nixpkgs.nixlore.dev>
In-Reply-To: <516830.rc3983430936@nixpkgs.nixlore.dev>
References: <516830@nixpkgs.nixlore.dev> <516830.rc3983430936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516830#discussion_r4004889376
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchzip,
> +  nix-update-script,
> +}:
> +buildNpmPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "9router";
> +  version = "0.4.18";

@SuperSandro2000 it have been changed to the latest version 0.5.75
