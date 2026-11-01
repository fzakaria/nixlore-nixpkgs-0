From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 5.2.5 -> 6.0.1
Date: Sun, 01 Nov 2026 18:38:04 +0000
Message-ID: <581848.rc4436858688@nixpkgs.nixlore.dev>
In-Reply-To: <581848.patch.b55a7e729270@nixpkgs.nixlore.dev>
References: <581848@nixpkgs.nixlore.dev> <581848.patch.b55a7e729270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581848#discussion_r4436858688
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix

```suggestion
```

`"Moved from libxml2 to the Rust-based dom_query (built on html5ever), which should eliminate a whole category of crashes`"

Has been completely removed upstream with [`eac6441`](https://gitlab.com/news-flash/news_flash_gtk/-/commit/eac64416d3a9047dedb3c958662cb816490a3ced) so we should be able to remove it here too.
