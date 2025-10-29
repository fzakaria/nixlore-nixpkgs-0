From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/restic: restic module should support --stdin-from-command
Date: Wed, 29 Oct 2025 09:33:08 +0000
Message-ID: <456689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456689
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently learned about [--stdin-from-command](https://restic.readthedocs.io/en/latest/040_backup.html#reading-data-from-a-command), and it seems like it would be a much cleaner way to backup databases than creating a dump file with pre-backup-commands. However, the module does not seem to support having neither of `files` nor `dynamicFilesFrom`. `--stdin-from-command` could be a 3rd option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456689
