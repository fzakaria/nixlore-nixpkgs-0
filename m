From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 13 Aug 2026 13:03:06 +0000
Message-ID: <549709.rc3775566578@nixpkgs.nixlore.dev>
In-Reply-To: <549709.patch.562aba6814e0@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev> <549709.patch.562aba6814e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#discussion_r3775566578
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -185,7 +184,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
>  
>    passthru = {
>      dashboard = python.pkgs.esphome-dashboard;

Dashboard is removed, so this line should probably also go?

```suggestion

```
