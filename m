From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlist: 4.1.0 -> 4.1.4
Date: Sat, 11 Oct 2025 14:30:14 +0000
Message-ID: <447080.c3393383502@nixpkgs.nixlore.dev>
In-Reply-To: <447080@nixpkgs.nixlore.dev>
References: <447080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447080#issuecomment-3393383502
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447080`
Commit: `7db71fc7d360afa860e0790492a5ba940e0e1458`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openlist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openlist

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- openlist

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- openlist

---

Error logs: `x86_64-darwin`

openlist
<pre>buildPhase completed in 4 minutes 35 seconds
Running phase: checkPhase
ok      github.com/OpenListTeam/OpenList/v4/drivers/local       0.962s [no tests to run]
ok      github.com/OpenListTeam/OpenList/v4/drivers/url_tree    0.689s
ok      github.com/OpenListTeam/OpenList/v4/internal/errs       0.432s
ok      github.com/OpenListTeam/OpenList/v4/internal/net        0.841s
ok      github.com/OpenListTeam/OpenList/v4/internal/op 2.270s
ok      github.com/OpenListTeam/OpenList/v4/internal/stream     0.636s
ok      github.com/OpenListTeam/OpenList/v4/pkg/aria2/rpc       0.661s [no tests to run]
ok      github.com/OpenListTeam/OpenList/v4/pkg/buffer  0.436s
ok      github.com/OpenListTeam/OpenList/v4/pkg/cron    3.431s
ok      github.com/OpenListTeam/OpenList/v4/pkg/generic_sync    0.664s
ok      github.com/OpenListTeam/OpenList/v4/pkg/gowebdav        0.441s
ok      github.com/OpenListTeam/OpenList/v4/pkg/singleflight    0.484s
--- FAIL: TestTask_Cancel (0.01s)
    task_test.go:48: task is running
    task_test.go:61: task status not canceled: canceling
FAIL
FAIL    github.com/OpenListTeam/OpenList/v4/pkg/task    1.587s
FAIL</pre>
