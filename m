From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] beads: 0.42.0 -> 0.49.0
Date: Fri, 30 Jan 2026 21:45:16 +0000
Message-ID: <483469.c3825915500@nixpkgs.nixlore.dev>
In-Reply-To: <483469@nixpkgs.nixlore.dev>
References: <483469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483469#issuecomment-3825915500
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as fate seems to have it, I got myself a MBP today. I will try to debug it in the upcomming days, since I have to setup the system (procrastinating my deadline tomorrow...).

> Hi, 0.49.1 was released a few days ago, would it be possible to update this PR ?
> 
> Cheers,

Still the same...

```log
beads> auto-migrate: skipping migration, database does not exist: /nix/var/nix/builds/nix-35896-2381735244/TestAutoMigrateOnVersionBump_NoDatabase1377730811/001/nonexistent.dbauto-migrate: migrating database from 0.22.0 to 0.49.1auto-migrate: successfully migrated database to version 0.49.1auto-migrate: database already at version 0.49.1Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/TestShouldDisableDaemonForWorktreereturns_true_in_worktree_with2617288832/002/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/TestShouldDisableDaemonForWorktreereturns_false_in_worktree_wit140094565/002/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/TestShouldDisableDaemonForWorktreereturns_false_in_worktree_wit455700672/002/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/TestShouldAutoStartDaemonWorktreeIntegrationdisables_auto-start1716254775/002/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/TestShouldAutoStartDaemonWorktreeIntegrationenables_auto-start_1921669073/002/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/TestShouldAutoStartDaemonWorktreeIntegrationBEADS_NO_DAEMON_sti2570263394/002/.beads/config.yaml
beads> Debug: loaded config from /nix/var/nix/builds/nix-35896-2381735244/source/.beads/config.yaml
beads> FAIL
beads> FAIL     github.com/steveyegge/beads/cmd/bd      58.892s
beads> FAIL
```
