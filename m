From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 06 Apr 2026 07:17:11 +0000
Message-ID: <507060.rc3038348305@nixpkgs.nixlore.dev>
In-Reply-To: <507060.rc3038347702@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.rc3038347702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3038348305
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    install -Dm755 kloak $out/bin/kloak
> +
> +    if [ -f man/kloak.8.ronn ]; then
> +      ronn --roff man/kloak.8.ronn
> +      install -Dm644 man/kloak.8 \
> +        $out/share/man/man8/kloak.8
> +    fi

Upstream always comes with `./man`, there is no need to check.
