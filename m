From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 20:47:39 +0000
Message-ID: <452097.rc2433902472@nixpkgs.nixlore.dev>
In-Reply-To: <452097.rc2431249015@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.rc2431249015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2433902472
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    minipro
> +    libxkbcommon
> +    mesa
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D fireminipro $out/bin/fireminipro

I respect your views, but I don't really understand why you think it's "frustrating".  We might have different opinions on things, but share a common goal.  As long as we respect each other, what's wrong with listening and/or asking why one thinks something is better that way?
