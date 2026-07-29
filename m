From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Wed, 29 Jul 2026 23:28:13 +0000
Message-ID: <509379.rc3678719559@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3666612131@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3666612131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3678719559
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260729232813.uarXfz4dahaNPEy0RthsGXTw92j6enB6JOszxR2NZ6E@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [
> +    fuse
> +    icu78
> +    libuuid
> +    libxml2
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-declaration-after-statement";

Oh, that's a good catch, yes.
