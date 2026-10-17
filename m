From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Sat, 17 Oct 2026 00:22:22 +0000
Message-ID: <574272.rc4300462693@nixpkgs.nixlore.dev>
In-Reply-To: <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev> <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#discussion_r4300462693
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  vimUtils,
> +  cosh,
> +  symlinkJoin,
> +  ftdetect ? true,
> +  writeTextDir,

suggestion (non-blocking): this goes with the `src` suggestion below, which needs `writeText` instead of `symlinkJoin` and `writeTextDir`.

```suggestion
  ftdetect ? true,
  writeText,
```
