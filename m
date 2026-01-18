From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghq: enable tests
Date: Sun, 18 Jan 2026 14:45:48 +0000
Message-ID: <481317.r3675526761@nixpkgs.nixlore.dev>
In-Reply-To: <481317@nixpkgs.nixlore.dev>
References: <481317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481317#pullrequestreview-3675526761
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :+1:

NOTE:
nixpkgs-review failed on the Darwin GHA runner with `sandbox=true`, but succeeded after retrying with `sandbox=false`.

---

`sandbox=true`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481317`
Commit: `3e50c16508611c8381b6521150dd127b23764941`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ghq
- gst

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ghq
- gst

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- ghq
- gst

---

Error logs: `x86_64-darwin`

ghq
<pre>       git svn clone https://example.com/git/repo/branches/hello /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
       git svn clone -r1872031:HEAD https://example.com/git/repo/branches/develop /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
        hg clone https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
        hg pull --update
        hg clone https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
        hg clone --branch hello https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
     darcs get https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
     darcs get --lazy https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
     darcs pull
     pijul clone https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
     pijul pull
       bzr branch https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
       bzr pull --overwrite
       bzr branch https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo
    fossil clone https://example.com/git/repo /nix/var/nix/builds/nix-77714-3428578865/ghq-test1903364569/repo/.fossil
    fossil open .fossil
    fossil update
FAIL
FAIL	github.com/x-motemen/ghq	0.953s
FAIL</pre>

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- ghq
- gst

---

Error logs: `aarch64-darwin`

ghq
<pre>       git svn clone https://example.com/git/repo/branches/hello /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
       git svn clone -r1872031:HEAD https://example.com/git/repo/branches/develop /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
        hg clone https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
        hg pull --update
        hg clone https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
        hg clone --branch hello https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
     darcs get https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
     darcs get --lazy https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
     darcs pull
     pijul clone https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
     pijul pull
       bzr branch https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
       bzr pull --overwrite
       bzr branch https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo
    fossil clone https://example.com/git/repo /nix/var/nix/builds/nix-19129-232258086/ghq-test1315548242/repo/.fossil
    fossil open .fossil
    fossil update
FAIL
FAIL	github.com/x-motemen/ghq	0.794s
FAIL</pre>

---

`sandbox=false`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481317`
Commit: `3e50c16508611c8381b6521150dd127b23764941`

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- ghq
- gst

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- ghq
- gst

Reviewed-by: kachick <kachick@users.noreply.github.com>
