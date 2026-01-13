From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Tue, 13 Jan 2026 10:23:15 +0000
Message-ID: <462254.rc2685769202@nixpkgs.nixlore.dev>
In-Reply-To: <462254.rc2684400512@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.rc2684400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2685769202
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -75,8 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "https://github.com/helge17/tuxguitar";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> -    license = lib.licenses.lgpl2;
> +    license = lib.licenses.lgpl2Plus;

I took a close look at LICENSE from sourceforge tar.gz. It is lgpl2.1plus


This library is free software; you can redistribute it and/or
modify it under the terms of the GNU Lesser General Public
License as published by the Free Software Foundation; either
version 2.1 of the License, or (at your option) any later version.
