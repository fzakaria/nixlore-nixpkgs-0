From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librest: drop unused 0.8 release, rename from librest_1_0
Date: Sat, 30 May 2026 09:23:21 +0000
Message-ID: <525816.rc3328508002@nixpkgs.nixlore.dev>
In-Reply-To: <525816.patch.cb65c8cae2ed@nixpkgs.nixlore.dev>
References: <525816@nixpkgs.nixlore.dev> <525816.patch.cb65c8cae2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525816#discussion_r3328508002
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -15,6 +15,8 @@
>  
>  - `requireFile` now sets `meta.license = lib.licenses.unfree` by default. Users of `requireFile`-based derivations that preserve this default will need to explicitly allow their evaluation as described in [](#sec-allow-unfree).
>  
> +- `librest` has been upgraded from 0.8 to 0.10, and `librest_1_0` is now an alias for it.

This makes it sound too much like we only had 0.8, maybe something like

> `librest` providing 0.7 ABI was removed. `librest_1_0` providing 1.0 ABI was renamed to `librest` and `librest_1_0` was kept as an alias.
