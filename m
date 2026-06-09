From: "lpulley" <lpulley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.18.1 -> 0.19.0
Date: Tue, 09 Jun 2026 18:48:05 +0000
Message-ID: <530032.c4662974469@nixpkgs.nixlore.dev>
In-Reply-To: <530032@nixpkgs.nixlore.dev>
References: <530032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530032#issuecomment-4662974469
X-GitHub-Login: lpulley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe https://github.com/restic/restic/issues/5767 / https://github.com/restic/restic/pull/21797 is breaking `restic.passthru.tests.restic`:

```
restic: must succeed: diff -ru /nix/store/990pvjghibgcj4zyblcxzza8id4cq7yg-test-files-to-backup /tmp/restore-2/opt
restic: output: Only in /tmp/restore-2/opt: excluded_file_1
Only in /tmp/restore-2/opt: excluded_file_2
```
