From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmsdos: init at unstable-2021-02-06
Date: Sat, 16 Aug 2025 11:27:14 +0000
Message-ID: <433974.rc2280387144@nixpkgs.nixlore.dev>
In-Reply-To: <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
References: <433974@nixpkgs.nixlore.dev> <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433974#discussion_r2280387144
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmsdos/package.nix b/pkgs/by-name/dm/dmsdos/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    description = "Linux utilities to handle dos/win95 doublespace/drivespace/stacker";
> +    homepage = "https://github.com/sandsmark/dmsdos.git";
> +    changelog = "https://github.com/sandsmark/dmsdos/blob/${src.rev}/NEWS";

```suggestion
    changelog = "https://github.com/sandsmark/dmsdos/blob/${finalAttrs.src.rev}/NEWS";
```
