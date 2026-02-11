From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.105.0 -> 0.108.0
Date: Wed, 11 Feb 2026 10:32:09 +0000
Message-ID: <489377.c3883565970@nixpkgs.nixlore.dev>
In-Reply-To: <489377@nixpkgs.nixlore.dev>
References: <489377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489377#issuecomment-3883565970
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489377`
Commit: [`bbb822167f9003a31a708a5a4b1982e8da341bc0`](https://github.com/NixOS/nixpkgs/commit/bbb822167f9003a31a708a5a4b1982e8da341bc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbb822167f9003a31a708a5a4b1982e8da341bc0..pull/489377/head))
Merge: [`e9aa1464f949d236fd53a63cdff716dcae76b248`](https://github.com/NixOS/nixpkgs/commit/e9aa1464f949d236fd53a63cdff716dcae76b248)

Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/21901042709

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-linux`

grype
<pre>ok  	github.com/anchore/grype/internal/format	0.019s
ok  	github.com/anchore/grype/internal/schemaver	0.004s
ok  	github.com/anchore/grype/internal/stringutil	0.004s
--- FAIL: Test_dpkgUseCPEsForEOLEnvVar (0.01s)
    --- FAIL: Test_dpkgUseCPEsForEOLEnvVar/env_var_true_enables_CPE_matching_for_EOL (0.01s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_dpkgUseCPEsForEOLEnvVar/env_var_false_disables_CPE_matching_for_EOL (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_dpkgUseCPEsForEOLEnvVar/default_is_false (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
--- FAIL: Test_rpmUseCPEsForEOLEnvVar (0.00s)
    --- FAIL: Test_rpmUseCPEsForEOLEnvVar/env_var_true_enables_CPE_matching_for_EOL (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_rpmUseCPEsForEOLEnvVar/env_var_false_disables_CPE_matching_for_EOL (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_rpmUseCPEsForEOLEnvVar/default_is_false (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
FAIL
FAIL	github.com/anchore/grype/test/cli	0.029s
FAIL</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-linux`

grype
<pre>ok  	github.com/anchore/grype/internal/format	0.017s
ok  	github.com/anchore/grype/internal/schemaver	0.003s
ok  	github.com/anchore/grype/internal/stringutil	0.003s
--- FAIL: Test_dpkgUseCPEsForEOLEnvVar (0.01s)
    --- FAIL: Test_dpkgUseCPEsForEOLEnvVar/env_var_true_enables_CPE_matching_for_EOL (0.01s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_dpkgUseCPEsForEOLEnvVar/env_var_false_disables_CPE_matching_for_EOL (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_dpkgUseCPEsForEOLEnvVar/default_is_false (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
--- FAIL: Test_rpmUseCPEsForEOLEnvVar (0.00s)
    --- FAIL: Test_rpmUseCPEsForEOLEnvVar/env_var_true_enables_CPE_matching_for_EOL (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_rpmUseCPEsForEOLEnvVar/env_var_false_disables_CPE_matching_for_EOL (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
    --- FAIL: Test_rpmUseCPEsForEOLEnvVar/default_is_false (0.00s)
        utils_test.go:78: unable to find repo root dir: exit status 128
FAIL
FAIL	github.com/anchore/grype/test/cli	0.034s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-darwin`

grype
<pre>testing.tRunner.func1.2({0x107280960, 0xc00068d9c0})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x107280960?, 0xc00068d9c0?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x107869c20, 0xc0001b9080})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/anchore/grype/cmd/grype/cli/commands.Test_ListingUserAgent.func1(0xc0002b9880)
	/nix/build/nix-4541-2511797025/source/cmd/grype/cli/commands/db_list_test.go:45 +0xd0
testing.tRunner(0xc0002b9880, 0x107855288)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 13
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/anchore/grype/cmd/grype/cli/commands	3.659s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-darwin`

grype
<pre>testing.tRunner.func1.2({0x106af04a0, 0x1400086c940})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x106af04a0?, 0x1400086c940?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1070dcaa0, 0x140001b6a80})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/anchore/grype/cmd/grype/cli/commands.Test_ListingUserAgent.func1(0x14000103dc0)
	/nix/build/nix-11788-2760999929/source/cmd/grype/cli/commands/db_list_test.go:45 +0xb4
testing.tRunner(0x14000103dc0, 0x1070c8128)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 14
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/anchore/grype/cmd/grype/cli/commands	0.075s
FAIL</pre>
