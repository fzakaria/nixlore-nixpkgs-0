From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Fri, 13 Nov 2026 17:14:07 +0000
Message-ID: <538136.rc4566367216@nixpkgs.nixlore.dev>
In-Reply-To: <538136.patch.7b662b090e64@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.patch.7b662b090e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r4566367216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvbroadcast/package.nix b/pkgs/by-name/nv/nvbroadcast/package.nix
> @@ -0,0 +1,332 @@
> [...]
> +  v4l-utils,
> +  writableTmpDirAsHomeHook,
> +  writeShellScript,
> +  zlib,
> +}:
> +
> +let
> +  av = python313Packages.av.overridePythonAttrs (oldAttrs: rec {

I don't think overrides like this will fly with our the guidelines
