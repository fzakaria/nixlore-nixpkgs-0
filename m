From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Sat, 06 Dec 2025 04:12:57 +0000
Message-ID: <464143.c3619446442@nixpkgs.nixlore.dev>
In-Reply-To: <464143@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#issuecomment-3619446442
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464143`
Commit: [`95057ea2a91ddc19ecc0f38306591ec6f81c0c6a`](https://github.com/NixOS/nixpkgs/commit/95057ea2a91ddc19ecc0f38306591ec6f81c0c6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/95057ea2a91ddc19ecc0f38306591ec6f81c0c6a..pull/464143/head))
Merge: [`6d82b47e0130321b0b7655d360c54e46257b5da9`](https://github.com/NixOS/nixpkgs/commit/6d82b47e0130321b0b7655d360c54e46257b5da9)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19982734033

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- beads

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- beads

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beads

---

Error logs: `x86_64-darwin`

beads
<pre>  &quot;target_prefix&quot;: &quot;test&quot;
}
Test

Usage:
  search [query] [flags]

Flags:
  -h, --help   help for search
→ Auto-compacting deletions manifest (13 entries &gt; 5 threshold)...
  Pruned 10 entries older than 1 days, kept 3 entries

💡 Tip: Always show tip
🔄 bd upgraded from v0.22.0 to v0.27.2 since last use
💡 Run &#x27;bd upgrade review&#x27; to see what changed
💊 Run &#x27;bd doctor&#x27; to verify upgrade completed cleanly

auto-migrate: skipping migration, database does not exist: /nix/build/nix-13430-1624577605/TestAutoMigrateOnVersionBump_NoDatabase1576490885/001/nonexistent.dbauto-migrate: migrating database from 0.22.0 to 0.27.2auto-migrate: successfully migrated database to version 0.27.2auto-migrate: database already at version 0.27.2FAIL
FAIL	github.com/steveyegge/beads/cmd/bd	43.690s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- beads

---

Error logs: `aarch64-darwin`

beads
<pre>  &quot;target_prefix&quot;: &quot;test&quot;
}
Test

Usage:
  search [query] [flags]

Flags:
  -h, --help   help for search
→ Auto-compacting deletions manifest (13 entries &gt; 5 threshold)...
  Pruned 10 entries older than 1 days, kept 3 entries

💡 Tip: Always show tip
🔄 bd upgraded from v0.22.0 to v0.27.2 since last use
💡 Run &#x27;bd upgrade review&#x27; to see what changed
💊 Run &#x27;bd doctor&#x27; to verify upgrade completed cleanly

auto-migrate: skipping migration, database does not exist: /nix/build/nix-6284-474688686/TestAutoMigrateOnVersionBump_NoDatabase3440793742/001/nonexistent.dbauto-migrate: migrating database from 0.22.0 to 0.27.2auto-migrate: successfully migrated database to version 0.27.2auto-migrate: database already at version 0.27.2FAIL
FAIL	github.com/steveyegge/beads/cmd/bd	8.176s
FAIL</pre>
