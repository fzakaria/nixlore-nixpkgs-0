From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dashcore: init at 22.1.3
Date: Thu, 21 Aug 2025 08:20:36 +0000
Message-ID: <435503.rc2290286282@nixpkgs.nixlore.dev>
In-Reply-To: <435503.patch.07efd88c3ed6@nixpkgs.nixlore.dev>
References: <435503@nixpkgs.nixlore.dev> <435503.patch.07efd88c3ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435503#discussion_r2290286282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dashcore/default.nix b/pkgs/applications/blockchains/dashcore/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +      divisible and fast. It can be spent securely both online and in person with only
> +      minimal transaction fees.
> +    '';
> +    homepage = "https://www.dash.org/";
> +    changelog = "https://github.com/dashpay/dash/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ktechmidas ];
> +    platforms = platforms.unix;

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ktechmidas ];
    platforms = lib.platforms.unix;
```
