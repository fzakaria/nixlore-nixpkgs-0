From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiddl: init at 3.4.4
Date: Thu, 15 Oct 2026 10:30:10 +0000
Message-ID: <574197.rc4281871695@nixpkgs.nixlore.dev>
In-Reply-To: <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
References: <574197@nixpkgs.nixlore.dev> <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574197#discussion_r4281871695
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  fetchPypi,
> +  nix-update-script,
> +  python3Packages,
> +  lib,
> +  ...
> +}:
> +python3Packages.buildPythonApplication (finalAttrs: rec {

`finalAttrs`’s fixed point means you don’t need `rec`
