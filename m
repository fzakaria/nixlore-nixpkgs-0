From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Thu, 10 Sep 2026 16:27:23 +0000
Message-ID: <560735.rc3981270576@nixpkgs.nixlore.dev>
In-Reply-To: <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3981270576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,433 @@
> [...]
> +      install -m 755 libwsnet.so $out/lib/
> +      cp -r $src/include/* $out/include/
> +      cp -r $src/src $out/include/wsnet_internal
> +      runHook postInstall
> +    '';
> +  };
> +
> +  # 6. Control D DNS Forwarding Proxy (ctrld)

and this
