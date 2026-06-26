From: "szhekpisov" <szhekpisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffyml: init at 1.6.1
Date: Fri, 26 Jun 2026 12:58:24 +0000
Message-ID: <527113.rc3481517322@nixpkgs.nixlore.dev>
In-Reply-To: <527113.rc3359058402@nixpkgs.nixlore.dev>
References: <527113@nixpkgs.nixlore.dev> <527113.rc3359058402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527113#discussion_r3481517322
X-GitHub-Login: szhekpisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffyml/package.nix b/pkgs/by-name/di/diffyml/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "diffyml";
> +  version = "1.6.1";

Hi @kpbaks, thank you for nominating `diffyml` for nix packages! I opened https://github.com/NixOS/nixpkgs/pull/535583 for version 1.7.0, as 1.26.4 was merged into master yesterday.
