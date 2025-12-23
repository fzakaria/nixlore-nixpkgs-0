From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PerconaToolkit: fix hash mismatch
Date: Tue, 23 Dec 2025 00:52:45 +0000
Message-ID: <473048.c3684672936@nixpkgs.nixlore.dev>
In-Reply-To: <473048@nixpkgs.nixlore.dev>
References: <473048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473048#issuecomment-3684672936
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473048
- Attribute: `perlPackages.PerconaToolkit`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).perlPackages.PerconaToolkit.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/b36wfqifa9rgghws8bwysmvf263j4isb-source.drv
building '/nix/store/b36wfqifa9rgghws8bwysmvf263j4isb-source.drv'...
source> structuredAttrs is enabled
source> exporting https://github.com/percona/percona-toolkit.git (rev v3.7.0) into /nix/store/iqi05k9026yqxiwzximi1w332miipy1n-source
source> Initialized empty Git repository in /nix/store/iqi05k9026yqxiwzximi1w332miipy1n-source/.git/
source> remote: Enumerating objects: 3567, done.
source> remote: Counting objects: 100% (3567/3567), done.
source> remote: Compressing objects: 100% (2523/2523), done.
source> remote: Total 3567 (delta 1160), reused 2385 (delta 910), pack-reused 0 (from 0)
source> Receiving objects: 100% (3567/3567), 21.74 MiB | 20.48 MiB/s, done.
source> Resolving deltas: 100% (1160/1160), done.
source> From https://github.com/percona/percona-toolkit
source>  * tag               v3.7.0     -> FETCH_HEAD
source> Switched to a new branch 'fetchgit'
source> Enumerating objects: 3566, done.
source> Counting objects: 100% (3566/3566), done.
source> Compressing objects: 100% (3432/3432), done.
source> Writing objects: 100% (3566/3566), done.
source> Total 3566 (delta 931), reused 2355 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 3566, done.
source> Nothing new to pack.

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).perlPackages.PerconaToolkit'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-eustack-resolver.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-fifo-split.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-find.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-fingerprint.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-fk-error-logger.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-heartbeat.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-index-usage.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-ioprofile.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-kill.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-mext.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-mysql-summary.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-online-schema-change.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-pmp.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-query-digest.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-replica-find.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-replica-restart.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-show-grants.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-sift.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-slave-delay.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-slave-find.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-slave-restart.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-stalk.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-summary.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-table-checksum.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-table-sync.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-table-usage.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-upgrade.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-variable-advisor.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/pt-visual-explain.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/man1/percona-toolkit.1p
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-align
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-archiver
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-config-diff
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-deadlock-logger
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-diskstats
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-duplicate-key-checker
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-eustack-resolver
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-fifo-split
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-find
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-fingerprint
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-fk-error-logger
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-heartbeat
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-index-usage
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-ioprofile
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-kill
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-mext
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-mysql-summary
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-online-schema-change
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-pmp
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-query-digest
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-replica-find
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-replica-restart
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-show-grants
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-sift
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-slave-delay
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-slave-find
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-slave-restart
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-stalk
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-summary
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-table-checksum
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-table-sync
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-table-usage
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-upgrade
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-variable-advisor
perl5.40.0-Percona-Toolkit> Installing /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-visual-explain
perl5.40.0-Percona-Toolkit> Appending installation info to /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/perllocal.pod
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-align
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-archiver
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-config-diff
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-deadlock-logger
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-diskstats
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-duplicate-key-checker
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-eustack-resolver
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-fifo-split
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-find
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-fingerprint
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-fk-error-logger
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-heartbeat
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-index-usage
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-kill
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-online-schema-change
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-query-digest
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-replica-find
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-replica-restart
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-show-grants
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-slave-delay
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-slave-find
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-slave-restart
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-table-checksum
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-table-sync
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-table-usage
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-upgrade
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-variable-advisor
perl5.40.0-Percona-Toolkit> shortenPerlShebang: rewriting shebang line in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin/pt-visual-explain
perl5.40.0-Percona-Toolkit> Running phase: fixupPhase
perl5.40.0-Percona-Toolkit> shrinking RPATHs of ELF executables and libraries in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0
perl5.40.0-Percona-Toolkit> checking for references to /build/ in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0...
perl5.40.0-Percona-Toolkit> gzipping man pages under /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/share/man/
perl5.40.0-Percona-Toolkit> patching script interpreter paths in /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0
perl5.40.0-Percona-Toolkit> stripping (with command strip and flags -S -p) in  /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/lib /nix/store/krqn6x18gph8xkkfrw1psfyw1702skmy-perl5.40.0-Percona-Toolkit-3.7.0/bin
```
