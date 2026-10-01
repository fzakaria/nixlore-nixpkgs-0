From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 01 Oct 2026 13:03:43 +0000
Message-ID: <556957.rc4155648661@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4155648661
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  stdenv,

Nothing is compiled, so `stdenvNoCC` works.
