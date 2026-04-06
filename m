From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 07:36:43 +0000
Message-ID: <503451.rc3038406859@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038406859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  wrapGAppsHook3,
> +  writeShellScript,
> +  xcb-imdkit,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bitwig-studio";

```suggestion
  pname = "bitwig-studio6";
```

This matches the actual package and directory name.  Was there any reason to name it just `bitwig-studio` instead?
