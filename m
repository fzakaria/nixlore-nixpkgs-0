From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kryoptic: 1.3.1 -> 1.4.0
Date: Tue, 27 Jan 2026 06:14:01 +0000
Message-ID: <470581.rc2730423361@nixpkgs.nixlore.dev>
In-Reply-To: <470581.rc2730378657@nixpkgs.nixlore.dev>
References: <470581@nixpkgs.nixlore.dev> <470581.rc2730378657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470581#discussion_r2730423361
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryoptic/package.nix b/pkgs/by-name/kr/kryoptic/package.nix
> @@ -8,35 +10,32 @@
>    openssl,
>    pkg-config,
>    sqlite,
> -  fips ? false,

Currently doesn't compile in nixpkgs (and never did). How they link against the FIPS OpenSSL is kind of weird and will take work upstream. They compile their own.
