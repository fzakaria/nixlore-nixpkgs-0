From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffyml: init at 1.6.1
Date: Sun, 28 Jun 2026 10:39:02 +0000
Message-ID: <527113.rc3487734658@nixpkgs.nixlore.dev>
In-Reply-To: <527113.rc3359058402@nixpkgs.nixlore.dev>
References: <527113@nixpkgs.nixlore.dev> <527113.rc3359058402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527113#discussion_r3487734658
X-GitHub-Login: kpbaks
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

Alright, I will close this one
