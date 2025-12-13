From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleos: init at 0.1.2
Date: Sat, 13 Dec 2025 15:18:39 +0000
Message-ID: <468753.rc2616362108@nixpkgs.nixlore.dev>
In-Reply-To: <468753.patch.5dc84589bb4d@nixpkgs.nixlore.dev>
References: <468753@nixpkgs.nixlore.dev> <468753.patch.5dc84589bb4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468753#discussion_r2616362108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleos/package.nix b/pkgs/by-name/ch/chameleos/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper
> +    wayland-protocols
> +  ];
> +
> +  buildInputs = [
> +    wayland

```suggestion
  ];

  buildInputs = [
    wayland
    wayland-protocols
```
