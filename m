From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Fri, 29 May 2026 19:56:57 +0000
Message-ID: <446590.rc3326621145@nixpkgs.nixlore.dev>
In-Reply-To: <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev> <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590#discussion_r3326621145
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  libusb1,
> +  udev,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "librevna";
> +  version = "1.6.5";
> +

```suggestion
__structuredAttrs = true;

```
