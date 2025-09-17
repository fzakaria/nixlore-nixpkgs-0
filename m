From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove bower
Date: Wed, 17 Sep 2025 00:27:30 +0000
Message-ID: <443594.rc2353926674@nixpkgs.nixlore.dev>
In-Reply-To: <443594.patch.a71bf6cd30a7@nixpkgs.nixlore.dev>
References: <443594@nixpkgs.nixlore.dev> <443594.patch.a71bf6cd30a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443594#discussion_r2353926674
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -20,6 +20,8 @@
>  
>  - `mono4` and `mono5` have been removed. Use `mono6` or `mono` instead.
>  
> +- Everything related to `bower` got removed as the last in-tree user of it migrated away from it.

```suggestion
- Everything related to `bower` was removed, as it is deprecated and not used by anything in nixpkgs.
```
