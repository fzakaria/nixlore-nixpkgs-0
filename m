From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.15.0 -> 0.16.0
Date: Sat, 07 Nov 2026 10:50:24 +0000
Message-ID: <583754.rc4501374781@nixpkgs.nixlore.dev>
In-Reply-To: <583754.patch.0987880e5896@nixpkgs.nixlore.dev>
References: <583754@nixpkgs.nixlore.dev> <583754.patch.0987880e5896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583754#discussion_r4501374781
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -63,37 +65,39 @@
> [...]
>        inherit version;
>  
>        src = fetchFromGitHub {
>          owner = "LukashonakV";
>          repo = "cava";
> -        tag = "v${version}";
> -        hash = "sha256-IX1B375gTwVDRjpRfwKGuzTAZOV2pgDWzUd4bW2cTDU=";
> +        rev = "${version}";

```suggestion
        rev = version;
```

nit (non blocking)

Also non-blocking: I would add a comment saying that this comes from `subprojects/libcava.wrap`
