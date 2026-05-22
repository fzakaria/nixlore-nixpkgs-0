From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aspy-refactor-imports: drop
Date: Fri, 22 May 2026 15:55:24 +0000
Message-ID: <523031.rc3289603016@nixpkgs.nixlore.dev>
In-Reply-To: <523031.rc3289457807@nixpkgs.nixlore.dev>
References: <523031@nixpkgs.nixlore.dev> <523031.rc3289457807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523031#discussion_r3289603016
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -87,6 +87,7 @@ mapAliases {
>    apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
>    APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
>    argon2_cffi = throw "'argon2_cffi' has been renamed to/replaced by 'argon2-cffi'"; # Converted to throw 2025-10-29
> +  aspy-refactor-imports = throw "'aspy-refactor-imports' has been renamed to/replaced by 'classify-imports'";

ugh, I knew I was forgetting something. thanks, done
