From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] syncyomi: 1.1.4 -> 1.1.7
Date: Sat, 28 Mar 2026 19:06:56 +0000
Message-ID: <504447.c4148634992@nixpkgs.nixlore.dev>
In-Reply-To: <504447@nixpkgs.nixlore.dev>
References: <504447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504447#issuecomment-4148634992
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504447`
Commit: [`2fbaf6ce6f8c1fefa078de05de0746affb4ccb11`](https://github.com/NixOS/nixpkgs/commit/2fbaf6ce6f8c1fefa078de05de0746affb4ccb11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fbaf6ce6f8c1fefa078de05de0746affb4ccb11..pull/504447/head))
Merge: [`633962ed3f4f57ec61f79e75123573a3ca7a790a`](https://github.com/NixOS/nixpkgs/commit/633962ed3f4f57ec61f79e75123573a3ca7a790a)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23692034094

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- syncyomi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- syncyomi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- syncyomi

---

Error logs: `x86_64-darwin`

syncyomi
<pre>Building subPackage ./internal/scheduler
Building subPackage ./internal/server
Building subPackage ./internal/sync
Building subPackage ./internal/update
Building subPackage ./internal/user
Building subPackage ./pkg/argon2id
Building subPackage ./pkg/errors
Building subPackage ./pkg/version
Building subPackage ./web
buildPhase completed in 1 minutes 58 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/SyncYomi/SyncYomi/internal/config	0.418s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-12454-391214727/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x705
FAIL	github.com/SyncYomi/SyncYomi/internal/database	0.606s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- syncyomi

---

Error logs: `aarch64-darwin`

syncyomi
<pre>Building subPackage ./internal/notification
Building subPackage ./internal/scheduler
Building subPackage ./internal/server
Building subPackage ./internal/sync
Building subPackage ./internal/update
Building subPackage ./internal/user
Building subPackage ./pkg/argon2id
Building subPackage ./pkg/errors
Building subPackage ./pkg/version
Building subPackage ./web
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/SyncYomi/SyncYomi/internal/config	0.009s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-6315-1641792969/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x594
FAIL	github.com/SyncYomi/SyncYomi/internal/database	0.036s
FAIL</pre>
