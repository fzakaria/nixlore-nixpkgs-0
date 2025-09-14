From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.12.12 -> 1.12.13
Date: Sun, 14 Sep 2025 18:29:15 +0000
Message-ID: <442615.rc2347493560@nixpkgs.nixlore.dev>
In-Reply-To: <442615.patch.4fcb5e4845c0@nixpkgs.nixlore.dev>
References: <442615@nixpkgs.nixlore.dev> <442615.patch.4fcb5e4845c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442615#discussion_r2347493560
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
> @@ -8,6 +8,8 @@
>    pkg-config,
>    python3,
>    cld2,
> +  cli11,
> +  fmt,

`Dependency fmt found: NO. Found 10.2.1 but need: '>=11.1'`

You need `fmt_11`
