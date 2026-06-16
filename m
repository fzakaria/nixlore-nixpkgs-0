From: "Martins3" <Martins3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Tue, 16 Jun 2026 08:36:56 +0000
Message-ID: <531858.rc3419260399@nixpkgs.nixlore.dev>
In-Reply-To: <531858.rc3410983082@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.rc3410983082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3419260399
X-GitHub-Login: Martins3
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

This is necessary, see https://github.com/crash-utility/crash/blob/master/gdb-16.2.patch
