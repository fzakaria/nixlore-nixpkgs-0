From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Tue, 10 Mar 2026 01:31:18 +0000
Message-ID: <497090.rc2908785672@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2908499927@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2908499927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2908785672
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    zlib
> +    gnutls
> +    libx11
> +  ];
> +
> +  buildFlags = [
> +    "DO_USERDIRS=1"
> +    # Makefile defaults

These should be completely redefined, yes. For some reason, building with Opus support seems to fail, so I will be keeping `USE_CODEC_OPUS=0`.
