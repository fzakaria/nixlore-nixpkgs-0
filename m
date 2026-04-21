From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.41.8 -> 2.2.3
Date: Tue, 21 Apr 2026 19:30:43 +0000
Message-ID: <512120.rc3119862873@nixpkgs.nixlore.dev>
In-Reply-To: <512120.patch.39e9ecc7029c@nixpkgs.nixlore.dev>
References: <512120@nixpkgs.nixlore.dev> <512120.patch.39e9ecc7029c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512120#discussion_r3119862873
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -137,6 +137,8 @@
>  
>  - `lima` has been updated from `1.x` to `2.x`. This major update includes several breaking changes, such as `/tmp/lima` no longer being mounted by default.
>  
> +- moon has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.

```suggestion
- `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
```

Sorry if this is a bit nit-picky but we should probably add some back quotes here. All other packages have it.
