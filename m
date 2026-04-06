From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] syncyomi: 1.1.4 -> 1.1.7
Date: Mon, 06 Apr 2026 06:13:43 +0000
Message-ID: <504447.rc3038159245@nixpkgs.nixlore.dev>
In-Reply-To: <504447.rc3030559799@nixpkgs.nixlore.dev>
References: <504447@nixpkgs.nixlore.dev> <504447.rc3030559799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504447#discussion_r3038159245
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -12,29 +12,29 @@
>  let
>    lockedEsbuild = esbuild.overrideAttrs (

The web build will fail if we use Nix’s esbuild.

```
Cannot start service: Host version "0.21.5" does not match binary version "0.27.2"
```
