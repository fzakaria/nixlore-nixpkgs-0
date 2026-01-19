From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Mon, 19 Jan 2026 10:44:02 +0000
Message-ID: <481461.rc2704214593@nixpkgs.nixlore.dev>
In-Reply-To: <481461.patch.7459fe949f29@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev> <481461.patch.7459fe949f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#discussion_r2704214593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -5,7 +5,7 @@
>    fetchpatch2,
>    openssl,
>    python3,
> -  enableNpm ? true,
> +  npmVersion ? false,

The flag name is now a bit confusing
