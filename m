From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saa: init at 1.5.0; ipmicfg: deprecate in favor of saa
Date: Wed, 15 Apr 2026 09:53:34 +0000
Message-ID: <510096.rc3085566186@nixpkgs.nixlore.dev>
In-Reply-To: <510096.patch.1d5f700dcc72@nixpkgs.nixlore.dev>
References: <510096@nixpkgs.nixlore.dev> <510096.patch.1d5f700dcc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510096#discussion_r3085566186
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saa/package.nix b/pkgs/by-name/sa/saa/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    homepage = "https://www.supermicro.com/en/support/resources/downloadcenter/smsdownload?category=SAA";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    maintainers = with lib.maintainers; [ sorki ];

Can you update this as well?  I don't use ipmicfg/saa anymore.
