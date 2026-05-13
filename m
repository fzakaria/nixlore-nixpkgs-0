From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] porymap: init at 6.3.1
Date: Wed, 13 May 2026 05:38:05 +0000
Message-ID: <518264.rc3231746548@nixpkgs.nixlore.dev>
In-Reply-To: <518264.patch.d59663f0ebcc@nixpkgs.nixlore.dev>
References: <518264@nixpkgs.nixlore.dev> <518264.patch.d59663f0ebcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518264#discussion_r3231746548
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porymap/package.nix b/pkgs/by-name/po/porymap/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "porymap";
> +  version = "6.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "huderlem";
> +    repo = "porymap";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
