From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-code: init at 1.4.10
Date: Thu, 10 Sep 2026 21:03:36 +0000
Message-ID: <559394.rc3983474879@nixpkgs.nixlore.dev>
In-Reply-To: <559394.patch.cb87d15d5186@nixpkgs.nixlore.dev>
References: <559394@nixpkgs.nixlore.dev> <559394.patch.cb87d15d5186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559394#discussion_r3983474879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-code/package.nix b/pkgs/by-name/mu/muse-code/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  src = fetchurl manifest.assets.${stdenv.hostPlatform.system};
> +
> +  dontUnpack = true;
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +

```suggestion
  dontUnpack = true;

```

Those are no-ops, so please leave them enabled
