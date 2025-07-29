From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Tue, 29 Jul 2025 05:38:56 +0000
Message-ID: <429170.rc2238585523@nixpkgs.nixlore.dev>
In-Reply-To: <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2238585523
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
> @@ -2,37 +2,48 @@
> [...]
> +  chromium,
>    pkg-config,
>    python3,
> +  runCommand,
> +  zstd,
>  }:
>  let
> -  chromium_version = "90.0.4417.1";

there is an update.sh file
