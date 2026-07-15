From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: drop simple `x86_64-darwin` mentions
Date: Wed, 15 Jul 2026 02:59:59 +0000
Message-ID: <541145.rc3584175295@nixpkgs.nixlore.dev>
In-Reply-To: <541145.rc3580637345@nixpkgs.nixlore.dev>
References: <541145@nixpkgs.nixlore.dev> <541145.rc3580637345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541145#discussion_r3584175295
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/source.json b/pkgs/by-name/no/notion-app/source.json
> @@ -0,0 +1,5 @@
> +{
> +  "version": "7.25.1",
> +  "url": "https://desktop-release.notion-static.com/Notion-7.25.1.zip",
> +  "hash": "sha512-HBhe2onWY44JbMVIfiLglyNDk1tqepwCerqbgUuI56mstBlg+B0KuepTl+plJODoTVtRasmrg/WRBw+ESWpEeg=="
> +}

Thanks; rebase mishap. I had already noticed the unexpected rebuild here but hadn’t taken the time to look at what happened. Fixed.
