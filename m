From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 9router: init at 0.5.75
Date: Thu, 10 Sep 2026 20:57:44 +0000
Message-ID: <516830.rc3983430936@nixpkgs.nixlore.dev>
In-Reply-To: <516830.patch.b1413adfd038@nixpkgs.nixlore.dev>
References: <516830@nixpkgs.nixlore.dev> <516830.patch.b1413adfd038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516830#discussion_r3983430936
X-GitHub-Login: SuperSandro2000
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

Can we update to the latest version?
