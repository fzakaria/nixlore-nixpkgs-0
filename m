From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Thu, 27 Nov 2025 05:42:55 +0000
Message-ID: <461178.rc2567240411@nixpkgs.nixlore.dev>
In-Reply-To: <461178.patch.d262d0019920@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev> <461178.patch.d262d0019920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#discussion_r2567240411
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -13,6 +13,8 @@
>  
>  - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
>  
> +- `lima` has been updated from `1.2.2` to `2.0.x`. This major update includes several breaking changes, such as `/tmp/lima` no longer being mounted by default.

I am unsure which file should contain this entry when backporting to `release-25.11`.

If `rl-2511.section.md` is the correct file, should I manually create the backport PR?
Or is it acceptable to merge the automated PR first and then move the entry?
