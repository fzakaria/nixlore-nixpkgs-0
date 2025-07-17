From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 11.0.3 -> 12.0.0
Date: Thu, 17 Jul 2025 17:46:50 +0000
Message-ID: <426131.c3084923067@nixpkgs.nixlore.dev>
In-Reply-To: <426131@nixpkgs.nixlore.dev>
References: <426131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426131#issuecomment-3084923067
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426131`
Commit: `21e98fc8a9087aaba3d6dd864e509e698915d62a`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 2 packages built:

- forgejo
- forgejo.data

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 2 packages failed to build:

- forgejo
- forgejo.data

---

Error logs: `aarch64-linux`

forgejo
<pre>2025/07/17 17:46:41 ...s/storage/storage.go:179:initRepoArchives() [I] Initialising Repository Archive storage with type: local
2025/07/17 17:46:41 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata217943390/repo-archive
2025/07/17 17:46:41 ...s/storage/storage.go:189:initPackages() [I] Initialising Packages storage with type: local
2025/07/17 17:46:41 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata217943390/packages
2025/07/17 17:46:41 ...s/storage/storage.go:200:initActions() [I] Initialising Actions storage with type: local
2025/07/17 17:46:41 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata217943390/actions_log
2025/07/17 17:46:41 ...s/storage/storage.go:204:initActions() [I] Initialising ActionsArtifacts storage with type: local
2025/07/17 17:46:41 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/go-build3422226542/b001/data/actions_artifacts
2025/07/17 17:46:42 ...xer/stats/indexer.go:41:populateRepoIndexer() [I] Populating the repo stats indexer with existing repositories
2025/07/17 17:46:42 ...xer/stats/indexer.go:82:populateRepoIndexer() [E] statsQueue.Push: already in queue
2025/07/17 17:46:42 ...xer/stats/indexer.go:87:populateRepoIndexer() [I] Done (re)populating the repo stats indexer with existing repositories
--- FAIL: TestRepoStatsIndex (5.24s)
    indexer_test.go:44:
        	Error Trace:	/build/source/modules/indexer/stats/indexer_test.go:44
        	Error:      	Received unexpected error:
        	            	context deadline exceeded
        	Test:       	TestRepoStatsIndex
FAIL
FAIL	forgejo.org/modules/indexer/stats	7.653s
FAIL</pre>
