From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucon64: init at 2.2.2
Date: Fri, 01 Aug 2025 12:17:21 +0000
Message-ID: <430088.rc2247834748@nixpkgs.nixlore.dev>
In-Reply-To: <430088.rc2247831608@nixpkgs.nixlore.dev>
References: <430088@nixpkgs.nixlore.dev> <430088.rc2247831608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430088#discussion_r2247834748
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/ucon64/package.nix b/pkgs/by-name/uc/ucon64/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  buildInputs = [
> +    zlib
> +    libusb1
> +  ];
> +
> +  preConfigure = ''
> +    cd src

> `sourceRoot = "${finalAttrs.src.name}/src"`?

Hi,
Yes have miss that.

Best Regards
