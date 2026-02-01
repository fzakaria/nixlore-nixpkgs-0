From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdsfactory: 9.20.1 -> 9.32.1; python313Packages.kfactory: 2.0.0 -> 2.3.0
Date: Sun, 01 Feb 2026 23:57:45 +0000
Message-ID: <485393.rc2752142086@nixpkgs.nixlore.dev>
In-Reply-To: <485393.patch.468d9b621d1a@nixpkgs.nixlore.dev>
References: <485393@nixpkgs.nixlore.dev> <485393.patch.468d9b621d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485393#discussion_r2752142086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdsfactory/default.nix b/pkgs/development/python-modules/gdsfactory/default.nix
> @@ -46,22 +48,29 @@
>  }:
>  buildPythonPackage rec {

Non-blocking: consider switching to `finalAttrs`.
