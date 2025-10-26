From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sun, 26 Oct 2025 01:29:48 +0000
Message-ID: <455683.rc2463151440@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2463151440
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-Dcpu=baseline" # Included in zig default flags
> +    "-Dtarget=native-linux-musl"
> +    "-Doptimize=ReleaseSafe"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/PixelGuys/Cubyz-libs";
> +    description = "Contains libraries used in Cubyz. ";

```suggestion
    description = "Contains libraries used in Cubyz";
```
