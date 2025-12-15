From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Mon, 15 Dec 2025 20:54:50 +0000
Message-ID: <457790.rc2620818001@nixpkgs.nixlore.dev>
In-Reply-To: <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev> <457790.patch.eb4edbad3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#discussion_r2620818001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluida-lv2/package.nix b/pkgs/by-name/fl/fluida-lv2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fluida-lv2";
> +  version = "0.9.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "brummer10";
> +    repo = "Fluida.lv2";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
