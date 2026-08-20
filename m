From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 20 Aug 2026 19:11:53 +0000
Message-ID: <549709.rc3824586161@nixpkgs.nixlore.dev>
In-Reply-To: <549709.patch.562aba6814e0@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev> <549709.patch.562aba6814e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#discussion_r3824586161
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -75,17 +72,16 @@ python.pkgs.buildPythonApplication (finalAttrs: {
>      aioesphomeapi

```suggestion
    (toPythonModule (platformio-core.override { python3 = python; }))
    aioesphomeapi
```
