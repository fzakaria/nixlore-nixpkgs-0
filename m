From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eca: init at 0.173.1
Date: Sun, 26 Jul 2026 09:17:08 +0000
Message-ID: <479537.rc3652169233@nixpkgs.nixlore.dev>
In-Reply-To: <479537.patch.b296fc8c8fd8@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev> <479537.patch.b296fc8c8fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#discussion_r3652169233
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/eca/package.nix b/pkgs/by-name/ec/eca/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  writableTmpDirAsHomeHook,
> +  versionCheckHook,
> +  testers,
> +}:
> +
> +buildGraalvmNativeImage (finalAttrs: {
> +  pname = "eca";
> +  version = "0.105.0";

Should this package init at the currently latest version, [0.150.1](https://github.com/editor-code-assistant/eca/releases/tag/0.150.1), or will it be updated later?
