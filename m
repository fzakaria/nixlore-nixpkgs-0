From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 14:20:32 +0000
Message-ID: <568656.rc4145630768@nixpkgs.nixlore.dev>
In-Reply-To: <568656.rc4145370396@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.rc4145370396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4145630768
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    #  "-DBUILD_TESTING=OFF"
> +    "-DCOMRADE_CRYPTO=auto"
> +    # Configure tries to download a list of active STUN servers
> +    # so we make it fallback to 3 hardcoded servers
> +    "-DCOMRADE_STUN_FALLBACK=ON"

what's the benefit?
