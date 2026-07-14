From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: drop simple `x86_64-darwin` mentions
Date: Tue, 14 Jul 2026 16:03:58 +0000
Message-ID: <541145.rc3580637345@nixpkgs.nixlore.dev>
In-Reply-To: <541145.patch.58a7504830df@nixpkgs.nixlore.dev>
References: <541145@nixpkgs.nixlore.dev> <541145.patch.58a7504830df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541145#discussion_r3580637345
X-GitHub-Login: dramforever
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

this looks wrong - it seems to be the x86_64-darwin link from the now-removed `sources.json` with an extra s.

not sure if it's exactly the same for 7.25.1 but at least afaict the latest urls i get from https://www.notion.com/desktop are

- x86_64 https://desktop-release.notion-static.com/Notion-7.26.0.dmg
- aarch64 https://desktop-release.notion-static.com/Notion-7.26.0-arm64.dmg
- (universal) https://desktop-release.notion-static.com/Notion-7.26.0-universal.dmg
