From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Tue, 13 Jan 2026 05:56:47 +0000
Message-ID: <473749.rc2684943686@nixpkgs.nixlore.dev>
In-Reply-To: <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2684943686
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DPORTABLE_BUILD=OFF"
> +  ];
> +
> +  postUnpack = ''
> +    ln -s ${finalAttrs.VGP_Data_Exchange}/* source/VGP_Data_Exchange

Will this work?

```suggestion
    ln -s ${finalAttrs.VGP_Data_Exchange} source/VGP_Data_Exchange
```
