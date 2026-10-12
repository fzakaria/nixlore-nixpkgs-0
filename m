From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: fix node-pty C++ runtime lookup on Linux
Date: Mon, 12 Oct 2026 22:24:32 +0000
Message-ID: <569702.rc4252857824@nixpkgs.nixlore.dev>
In-Reply-To: <569702.patch.dda9051cc8e5@nixpkgs.nixlore.dev>
References: <569702@nixpkgs.nixlore.dev> <569702.patch.dda9051cc8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569702#discussion_r4252857824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -74,6 +75,7 @@ stdenv.mkDerivation (
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isLinux [
>        copyDesktopItems
> +      patchelf

```suggestion
```
part of stdenv
