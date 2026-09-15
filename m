From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printer-driver-xprinter: init at 3.13.55
Date: Tue, 15 Sep 2026 07:19:04 +0000
Message-ID: <563458.rc4013007626@nixpkgs.nixlore.dev>
In-Reply-To: <563458.patch.36afe7c6eb56@nixpkgs.nixlore.dev>
References: <563458@nixpkgs.nixlore.dev> <563458.patch.36afe7c6eb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563458#discussion_r4013007626
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printer-driver-xprinter/package.nix b/pkgs/by-name/pr/printer-driver-xprinter/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "printer-driver-xprinter";
> +  version = "3.13.55";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://img5541.weyesimg.com/uploads/xprintertech.com/file/17858308138104.zip";

Not required, but it would be nice if you can write an update script that updates this since this is not a trivial URL substitution of version string.
