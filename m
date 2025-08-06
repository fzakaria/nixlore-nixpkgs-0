From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink-qt: init at 6.0.4
Date: Wed, 06 Aug 2025 04:32:12 +0000
Message-ID: <431321.rc2255836243@nixpkgs.nixlore.dev>
In-Reply-To: <431321.patch.85c5d4b2fa1a@nixpkgs.nixlore.dev>
References: <431321@nixpkgs.nixlore.dev> <431321.patch.85c5d4b2fa1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431321#discussion_r2255836243
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    python3-gnutls
> +    sipsimple
> +    sqlobject
> +    standard-imghdr
> +    xcaplib
> +  ];
> +
> +  dontWrapQrApps = true;

```suggestion
  dontWrapQtApps = true;
```
