From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 12:49:04 +0000
Message-ID: <431688.rc2260219801@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2260210765@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2260210765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260219801
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,28 @@ To add a package to Nixpkgs:
>  
>  (using "→" instead of "->" is also accepted)
>  
> +Using the `(pkg-name):` prefix is important beyond convensions - for automatic builds by CI, which is building all packages appearing in the commits' prefixes.

Maybe we should highlight/disambiguate that the PR title is not used by ofborg, freeing it to not have to use the unreadable-to-humans brace-expand syntax, and also be more summative of the whole PR
