From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saa: init at 1.5.0; ipmicfg: deprecate in favor of saa
Date: Wed, 15 Apr 2026 10:42:05 +0000
Message-ID: <510096.rc3085825883@nixpkgs.nixlore.dev>
In-Reply-To: <510096.rc3085566186@nixpkgs.nixlore.dev>
References: <510096@nixpkgs.nixlore.dev> <510096.rc3085566186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510096#discussion_r3085825883
X-GitHub-Login: youhaveme9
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

Updated!
