From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 29 Aug 2025 19:12:35 +0000
Message-ID: <435787.rc2310906025@nixpkgs.nixlore.dev>
In-Reply-To: <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev> <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#discussion_r2310906025
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -30,6 +30,8 @@
>  
>  - `mx-puppet-discord` was removed from nixpkgs along with its NixOS module as it was unmaintained and was the only user of sha1 hashes in tree.
>  
> +- `telepresence` was removed in favour of telepresence2.

```suggestion
- `telepresence` was removed.
  Consider upgrading to `telepresence2`.
```

Or, if we go for the alias-with-warning instead of removal:

```suggestion
- `telepresence` is now an alias for `telepresence2`.
  Previously, it was the obsolete and unmaintained version 1.
```
