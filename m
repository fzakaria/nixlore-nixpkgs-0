From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Tue, 16 Dec 2025 03:54:26 +0000
Message-ID: <464143.c3658617166@nixpkgs.nixlore.dev>
In-Reply-To: <464143@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#issuecomment-3658617166
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464143`
Commit: [`7344b08cc5b969a369eed727152e5f338a6635be`](https://github.com/NixOS/nixpkgs/commit/7344b08cc5b969a369eed727152e5f338a6635be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7344b08cc5b969a369eed727152e5f338a6635be..pull/464143/head))
Merge: [`bded9b7158dff45afc4261bc491db6baf1eb7c8e`](https://github.com/NixOS/nixpkgs/commit/bded9b7158dff45afc4261bc491db6baf1eb7c8e)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20255717146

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

auto-migrate: skipping migration, database does not exist: /nix/build/nix-6766-2550576832/TestAutoMigrateOnVersionBump_NoDatabase3866553262/001/nonexistent.dbauto-migrate: migrating database from 0.22.0 to 0.27.2auto-migrate: successfully migrated database to version 0.27.2auto-migrate: database already at version 0.27.2FAIL
FAIL	github.com/steveyegge/beads/cmd/bd	37.080s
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

auto-migrate: skipping migration, database does not exist: /nix/build/nix-10942-140405800/TestAutoMigrateOnVersionBump_NoDatabase1546762646/001/nonexistent.dbauto-migrate: migrating database from 0.22.0 to 0.27.2auto-migrate: successfully migrated database to version 0.27.2auto-migrate: database already at version 0.27.2FAIL
FAIL	github.com/steveyegge/beads/cmd/bd	9.233s
FAIL</pre>
