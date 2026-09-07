From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgschema: build in sandbox
Date: Mon, 07 Sep 2026 01:32:03 +0000
Message-ID: <560683.c5563762365@nixpkgs.nixlore.dev>
In-Reply-To: <560683@nixpkgs.nixlore.dev>
References: <560683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560683#issuecomment-5563762365
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560683`
Commit: `a8bcddf163646f6b7ff5abbe747b49372d7435b4`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pgschema

---

pgschema
<pre>Building subPackage ./internal/version
Building subPackage ./ir
Building subPackage ./ir/queries
Building subPackage ./testutil
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
go: downloading github.com/google/go-cmp v0.7.0
panic: Failed to start embedded PostgreSQL: failed to start embedded PostgreSQL: unable to init database using &#x27;/nix/store/zndqgdxn4p28iyax8raza3pfn7lkjw64-postgresql-18.6/bin/initdb -A password -U testuser -D /nix/var/nix/builds/nix-57835-2001643633/pgschema_tmp_20260907_013202_352b3da8/data --pwfile=/nix/var/nix/builds/nix-57835-2001643633/pgschema_tmp_20260907_013202_352b3da8/pwfile&#x27;: exit status 1
	initdb: could not look up effective user ID 56930: Operation not permitted

goroutine 1 [running]:
github.com/pgplex/pgschema/testutil.SetupPostgres({0x0, 0x0})
	/nix/var/nix/builds/nix-57835-2001643633/source/testutil/postgres.go:40 +0x12c
github.com/pgplex/pgschema/cmd.TestMain(0x6bfc30387720)
	/nix/var/nix/builds/nix-57835-2001643633/source/cmd/migrate_integration_test.go:37 +0x74
main.main()
	_testmain.go:82 +0x88
FAIL	github.com/pgplex/pgschema/cmd	0.773s
FAIL</pre>
