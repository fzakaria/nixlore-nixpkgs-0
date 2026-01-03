From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoswap: init at 1.2.2
Date: Sat, 03 Jan 2026 19:23:32 +0000
Message-ID: <476674.rc2659099421@nixpkgs.nixlore.dev>
In-Reply-To: <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
References: <476674@nixpkgs.nixlore.dev> <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476674#discussion_r2659099421
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoswap/package.nix b/pkgs/by-name/re/retoswap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      url = "https://github.com/retoaccess1/haveno-reto/releases/download/${releaseTag}/haveno-v${version}-linux-x86_64.AppImage";
> +      sha256 = "12lgjlx2g00ip8vs05x0xcqpc5bi8khn1m0rcgw1hs7r24nkpqik";
> +    };
> +
> +    aarch64-linux = {
> +      url = "https://github.com/retoaccess1/haveno-reto/releases/download/${releaseTag}/haveno-v${version}-linux-aarch64.AppImage";
> +      sha256 = "0yjbz9rr9vmicj73n6fl57l4q7z52hd6nqrhy7p24yaa1lrxkpva";
> +    };

It seems that the common pattern is `${version}-reto-app-${system}.AppImage`, so we can refactor this
