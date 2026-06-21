From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 1.71.2 -> 1.75.1
Date: Sun, 21 Jun 2026 07:48:23 +0000
Message-ID: <533812.r4539361106@nixpkgs.nixlore.dev>
In-Reply-To: <533812@nixpkgs.nixlore.dev>
References: <533812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533812#pullrequestreview-4539361106
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes are mostly the **Armor** rebrand + integration (formerly Ops/Vlt): `dotenvx login` and `dotenvx armor` are now first-class but optional, dotenvx stays local-first. Also packaging changes (named binaries, `@dotenvx/primitives`, `ext` commands first-class, `@dotenvx/next-env` shuffling) and a fix for 2 high-severity dependencies. 

No breaking changes to core encryption/run behavior.

Reviewed-by: kaynetik <kaynetik@users.noreply.github.com>
