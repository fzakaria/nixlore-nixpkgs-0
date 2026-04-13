From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Mon, 13 Apr 2026 11:07:57 +0000
Message-ID: <444137.rc3072558923@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r3072558923
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
> @@ -41,6 +41,9 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/kavishdevar/librepods";
>      description = "AirPods liberated from Apple's ecosystem";
>      license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3;
    mainProgram = "librepods";
```

We should set `mainProgram` here, otherwise `lib.getExe` complains in the module.
