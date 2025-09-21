From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.9.0
Date: Sun, 21 Sep 2025 07:27:36 +0000
Message-ID: <432313.rc2366030846@nixpkgs.nixlore.dev>
In-Reply-To: <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
References: <432313@nixpkgs.nixlore.dev> <432313.patch.842e2f772d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432313#discussion_r2366030846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  inherit targetFlutterPlatform;
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  buildInputs = [
> +    alsa-lib
> +    libdisplay-info
> +    mpv

```suggestion
    mpv-unwrapped
```
