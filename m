From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikz-editor: init at 0.5.2
Date: Thu, 23 Jul 2026 21:35:35 +0000
Message-ID: <534729.rc3641535987@nixpkgs.nixlore.dev>
In-Reply-To: <534729.patch.d55adb28731f@nixpkgs.nixlore.dev>
References: <534729@nixpkgs.nixlore.dev> <534729.patch.d55adb28731f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534729#discussion_r3641535987
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  webkitgtk_4_1,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tikz-editor";
> +  version = "0.4.0";
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
This is the default set by `buildRustPackage`
