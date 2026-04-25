From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlsrpt: add organization name to sender address
Date: Sat, 25 Apr 2026 08:58:31 +0000
Message-ID: <513018.rc3141734464@nixpkgs.nixlore.dev>
In-Reply-To: <513018.rc3141721370@nixpkgs.nixlore.dev>
References: <513018@nixpkgs.nixlore.dev> <513018.rc3141721370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513018#discussion_r3141734464
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlsrpt-reporter/package.nix b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
> @@ -34,6 +34,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      })
>      # https://github.com/sys4/tlsrpt-reporter/pull/48
>      ./logging.patch
> +    # Add organization name to From
> +    ./extended_from.patch

Added comment in upstream:
https://github.com/sys4/tlsrpt-reporter/issues/56#issuecomment-4318483002
