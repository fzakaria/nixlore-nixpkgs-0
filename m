From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 13:02:13 +0000
Message-ID: <440426.c3262110580@nixpkgs.nixlore.dev>
In-Reply-To: <440426@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#issuecomment-3262110580
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440426`
Commit: `b72f98c9010401a54834bf36b2f1933d2400a800`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plakar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- plakar

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- plakar

---

Error logs: `aarch64-linux`

plakar
<pre>ok      github.com/PlakarKorp/plakar/snapshot/importer/fs       0.269s
?       github.com/PlakarKorp/plakar/snapshot/importer/ftp      [no test files]
ok      github.com/PlakarKorp/plakar/snapshot/importer/s3       0.324s
?       github.com/PlakarKorp/plakar/snapshot/importer/sftp     [no test files]
?       github.com/PlakarKorp/plakar/snapshot/importer/stdio    [no test files]
ok      github.com/PlakarKorp/plakar/snapshot/vfs       1.880s
ok      github.com/PlakarKorp/plakar/storage    0.322s
ok      github.com/PlakarKorp/plakar/storage/backends/fs        0.398s
ok      github.com/PlakarKorp/plakar/storage/backends/http      0.272s
ok      github.com/PlakarKorp/plakar/storage/backends/null      0.226s
ok      github.com/PlakarKorp/plakar/storage/backends/ptar      0.252s
ok      github.com/PlakarKorp/plakar/storage/backends/s3        0.270s
?       github.com/PlakarKorp/plakar/storage/backends/sftp      [no test files]
ok      github.com/PlakarKorp/plakar/storage/backends/sqlite    0.228s
?       github.com/PlakarKorp/plakar/testing    [no test files]
?       github.com/PlakarKorp/plakar/testing/fileinfo   [no test files]
?       github.com/PlakarKorp/plakar/ui/v2      [no test files]
ok      github.com/PlakarKorp/plakar/utils/btreescan    0.436s
ok      github.com/PlakarKorp/plakar/versioning 0.100s
FAIL</pre>

---

Error logs: `aarch64-darwin`

plakar
<pre>ok  	github.com/PlakarKorp/plakar/snapshot/vfs	2.913s
ok  	github.com/PlakarKorp/plakar/storage	0.462s
ok  	github.com/PlakarKorp/plakar/storage/backends/fs	0.706s
ok  	github.com/PlakarKorp/plakar/storage/backends/http	0.535s
ok  	github.com/PlakarKorp/plakar/storage/backends/null	0.274s
ok  	github.com/PlakarKorp/plakar/storage/backends/ptar	0.732s
ok  	github.com/PlakarKorp/plakar/storage/backends/s3	0.755s
?   	github.com/PlakarKorp/plakar/storage/backends/sftp	[no test files]
ok  	github.com/PlakarKorp/plakar/storage/backends/sqlite	0.744s
?   	github.com/PlakarKorp/plakar/testing	[no test files]
?   	github.com/PlakarKorp/plakar/testing/fileinfo	[no test files]
?   	github.com/PlakarKorp/plakar/ui/v2	[no test files]
--- FAIL: TestBTreeScanMemory (0.01s)
    main_test.go:68: Expected log output to contain "scan finished. 9 items scanned", but it didn't
--- FAIL: TestBTreeScanPebble (0.21s)
    main_test.go:138: Expected log output to contain "scan finished. 9 items scanned", but it didn't
FAIL
FAIL	github.com/PlakarKorp/plakar/utils/btreescan	0.457s
ok  	github.com/PlakarKorp/plakar/versioning	0.371s
FAIL</pre>
