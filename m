From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 17:37:55 +0000
Message-ID: <461881.rc3329079594@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329078568@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329078568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329079594
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    "return vstr;"
> +    "return vstr + \"+NixOS\";"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
> +    "--replace-fail"
> +    "set(INSTALL_BUNDLE \"full\")"
> +    "set(INSTALL_BUNDLE \"nodeps\")"
> +  ]

forgot about that
