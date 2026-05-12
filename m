From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Tue, 12 May 2026 13:32:38 +0000
Message-ID: <518355.rc3226785907@nixpkgs.nixlore.dev>
In-Reply-To: <518355.patch.a103ad9dd8b2@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.patch.a103ad9dd8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3226785907
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +buildNimPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +
> +  pname = "pkgit";
> +  version = "0.0.11-cleanup";

This tag does not exist. The correct tag for the 0.0.11-cleanup [release](https://github.com/dacctal/pkgit/releases/tag/0.0.11) is 0.0.11.
