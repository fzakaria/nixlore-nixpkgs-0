From: "gowi-bonapp" <gowi-bonapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] beads: 0.42.0 -> 0.49.0
Date: Sun, 25 Jan 2026 18:29:54 +0000
Message-ID: <483469.c3797061144@nixpkgs.nixlore.dev>
In-Reply-To: <483469@nixpkgs.nixlore.dev>
References: <483469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483469#issuecomment-3797061144
X-GitHub-Login: gowi-bonapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483469`
Commit: `306e01a25447121a32a35c9c5683b80510e9b98f`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- beads

---

Error logs: `aarch64-darwin`

beads
<pre>💡 Run &#x27;bd upgrade review&#x27; to see what changed
💊 Run &#x27;bd doctor&#x27; to verify upgrade completed cleanly

auto-migrate: skipping migration, database does not exist: /nix/var/nix/builds/nix-50082-1939180347/TestAutoMigrateOnVersionBump_NoDatabase889245865/001/nonexistent.dbauto-migrate: migrating database from 0.22.0 to 0.49.0auto-migrate: successfully migrated database to version 0.49.0auto-migrate: database already at version 0.49.0Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/TestShouldDisableDaemonForWorktreereturns_true_in_worktree_with549011097/002/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/TestShouldDisableDaemonForWorktreereturns_false_in_worktree_wit1356371312/002/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/TestShouldDisableDaemonForWorktreereturns_false_in_worktree_wit1164442693/002/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/TestShouldAutoStartDaemonWorktreeIntegrationdisables_auto-start3654239700/002/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/TestShouldAutoStartDaemonWorktreeIntegrationenables_auto-start_3384862697/002/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/TestShouldAutoStartDaemonWorktreeIntegrationBEADS_NO_DAEMON_sti773327356/002/.beads/config.yaml
Debug: loaded config from /nix/var/nix/builds/nix-50082-1939180347/source/.beads/config.yaml
FAIL
FAIL	github.com/steveyegge/beads/cmd/bd	65.655s
FAIL</pre>
