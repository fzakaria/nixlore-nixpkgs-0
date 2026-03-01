From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-copy: init at 1.6.1
Date: Sun, 01 Mar 2026 04:10:41 +0000
Message-ID: <456824.rc2868387220@nixpkgs.nixlore.dev>
In-Reply-To: <456824.patch.d794a1237fa9@nixpkgs.nixlore.dev>
References: <456824@nixpkgs.nixlore.dev> <456824.patch.d794a1237fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456824#discussion_r2868387220
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clippy-copy/package.nix b/pkgs/by-name/cl/clippy-copy/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "clippy-copy";
> +  version = "1.6.1";

[v1.6.7](https://github.com/neilberkman/clippy/releases/tag/v1.6.7) is out if you wanna bump
