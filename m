From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Mon, 15 Jun 2026 04:08:23 +0000
Message-ID: <531858.rc3410983082@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3410983082
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/crash-utility/crash/archive/refs/tags/${finalAttrs.version}.tar.gz";
> +    sha256 = "1bxy724dwgnrkjjvk1qsdk4dm1lgqq5cfybc6fhbcds6gz3zh79w";
> +  };
> +
> +  gdbSrc = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/gdb/gdb-16.2.tar.gz";

Does this specifically require gdb 16.2? If not, you could reference `gdb.src` directly for automatic updates.
