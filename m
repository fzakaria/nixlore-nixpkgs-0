From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Mon, 29 Jun 2026 23:59:53 +0000
Message-ID: <536419.rc3495364899@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3488718208@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3488718208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3495364899
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -16,28 +15,63 @@
> [...]
> -  pcre,
> +
>    withNetRocks ? true,
>    openssl,
>    libssh,
>    samba,
>    libnfs,
>    neon,

Fixed
