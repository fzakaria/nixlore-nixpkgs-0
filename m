From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Thu, 10 Dec 2026 20:03:47 +0000
Message-ID: <459070.rc4878437103@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.4ae464ceb96e@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.4ae464ceb96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r4878437103
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +  makeWrapper,
> +  openal,
> +  openjdk25,
> +  pango,
> +  stdenv,
> +  vulkan-loader,
> +  writeScript,
> +  zlib,

```suggestion
  zlib,
  versionCheckHook,
```
