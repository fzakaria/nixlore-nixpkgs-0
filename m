From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Fri, 22 Aug 2025 18:26:14 +0000
Message-ID: <434361.rc2294396065@nixpkgs.nixlore.dev>
In-Reply-To: <434361.patch.a3eddc57a20e@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.patch.a3eddc57a20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2294396065
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neolight/package.nix b/pkgs/by-name/ne/neolight/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    include "neolight"
> +    .
> +    w
> +    EOF
> +
> +    ${ed}/bin/ed -v rules/evdev <<EOF
> +    a
> +    // BEGIN NEOLIGHT

Same here.
