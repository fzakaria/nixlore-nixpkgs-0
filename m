From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: 4.4.7.28397 -> 5.2.0.31950
Date: Mon, 04 May 2026 05:10:08 +0000
Message-ID: <435513.rc3179489194@nixpkgs.nixlore.dev>
In-Reply-To: <435513.patch.c030fec926b3@nixpkgs.nixlore.dev>
References: <435513@nixpkgs.nixlore.dev> <435513.patch.c030fec926b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435513#discussion_r3179489194
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcompare/package.nix b/pkgs/by-name/bc/bcompare/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/{bin,lib,share}
> +
> +      cp -R usr/{bin,lib,share} $out/
> +
> +      # Remove library that refuses to be autoPatchelf'ed

Why is this safe to do? Could you add a brief explanation?
