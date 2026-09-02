From: "koyfm" <koyfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper-headset: init at 1.10.1
Date: Wed, 02 Sep 2026 18:53:19 +0000
Message-ID: <559213.rc3917564107@nixpkgs.nixlore.dev>
In-Reply-To: <559213.rc3917177688@nixpkgs.nixlore.dev>
References: <559213@nixpkgs.nixlore.dev> <559213.rc3917177688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559213#discussion_r3917564107
X-GitHub-Login: koyfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyper-headset/package.nix b/pkgs/by-name/hy/hyper-headset/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  udevCheckHook,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "hyper-headset";
> +  version = "1.10.1";
> +

Fixed, thanks.
