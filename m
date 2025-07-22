From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Tue, 22 Jul 2025 01:11:04 +0000
Message-ID: <426511.rc2220717702@nixpkgs.nixlore.dev>
In-Reply-To: <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2220717702
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, cmake
> +, openssl
> +, pkg-config
> +,
> +}:

```suggestion
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  cmake,
  openssl,
  pkg-config,
}:
```
