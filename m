From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprq: init at 2.4
Date: Thu, 09 Jul 2026 14:34:55 +0000
Message-ID: <445748.rc3552439503@nixpkgs.nixlore.dev>
In-Reply-To: <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
References: <445748@nixpkgs.nixlore.dev> <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445748#discussion_r3552439503
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jprq/package.nix b/pkgs/by-name/jp/jprq/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {
> +  pname = "jprq";
> +  version = "2.4";
> +

```suggestion

  __structuredAttrs = true;

```
required for new packages
