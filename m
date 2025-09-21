From: "Nyxvectar" <Nyxvectar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Sun, 21 Sep 2025 07:47:03 +0000
Message-ID: <431371.rc2366051355@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2267919253@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2267919253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2366051355
X-GitHub-Login: Nyxvectar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +    license = lib.licenses.unfree;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ nyxvectar ];
> +  };

I'm sorry that I missed it (as same as the problem about using `finalAttrs`)
