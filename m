From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:15:35 +0000
Message-ID: <502210.rc2973275235@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.602b7e820e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973275235
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/service.nix b/pkgs/by-name/st/stirling-pdf/service.nix
> @@ -0,0 +1,213 @@
> [...]
> +    # - systemd user service
> +    #   - home manager service
> +    # - sysm service
> +    # - nod service
> +    #   - For this service I don't know if it makes sense (too heavy and libreoffice drv can work on android?)
> +    # - nix-darwin service
> +    #   - For this I honestly don't care because I can't get access to free macos to improve their situation
> +    #   - For this service I don't know if it makes sense (libreoffice drv can work on macos?)

I don't see darwin on the patforms for libreoffice, glad that's sorted
