From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Wed, 18 Mar 2026 14:39:17 +0000
Message-ID: <500692.rc2953905345@nixpkgs.nixlore.dev>
In-Reply-To: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev> <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#discussion_r2953905345
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    hash = "sha256-3qht1G2Qi+IhL/x9MMEAwM0exCav5iKtnZXTl6cwx3E=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/{applications,icons}}
> +
> +    cp $src/obdautodoctor $out/bin/
> +    cp $src/obdautodoctor.png $out/share/icons/

The more conventional location for this is `out/share/icons/hicolor/<scale>/apps`, see #428824.
