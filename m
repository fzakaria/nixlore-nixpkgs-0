From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Mon, 06 Oct 2025 15:02:27 +0000
Message-ID: <449108.rc2406858535@nixpkgs.nixlore.dev>
In-Reply-To: <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev> <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#discussion_r2406858535
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "wpewebkit";
> +  version = "2.50.0";
> +
> +  src = fetchurl {
> +    url = "https://wpewebkit.org/releases/wpewebkit-${version}.tar.xz";
> +    sha256 = "sha256-qa9ixeGFUbc4a324ZOi6gVbyGbjmxjmTS/bzpWeWmSI=";

Use hash.  You may need to regenerate the hash.

```suggestion
    hash = "...";
```
