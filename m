From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 21:42:59 +0000
Message-ID: <525997.rc3376532100@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376481365@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376481365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376532100
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/package.nix b/pkgs/by-name/pr/prototools/package.nix
> @@ -0,0 +1,118 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  versionCheckHook,
> +  protobuf,

Fixed. protobuf is now removed from package.nix's argument list. It is still consumed by fixtures.nix, but injected there automatically by callPackage.
