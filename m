From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.46.2 -> 0.47.0
Date: Thu, 21 May 2026 11:03:55 +0000
Message-ID: <522587.c4507539856@nixpkgs.nixlore.dev>
In-Reply-To: <522587@nixpkgs.nixlore.dev>
References: <522587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522587#issuecomment-4507539856
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522587`
Commit: `89c724818d7210af0c580848760347ba5fc95525`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kitty

---

kitty
<pre>--- PASS: TestCloneEnv (0.00s)
=== RUN   TestSSHBootstrapScriptLimit
--- PASS: TestSSHBootstrapScriptLimit (0.02s)
=== RUN   TestSSHTarfile
--- PASS: TestSSHTarfile (0.03s)
=== RUN   TestGetSSHOptions
--- PASS: TestGetSSHOptions (0.00s)
=== RUN   TestParseSSHArgs
--- PASS: TestParseSSHArgs (0.00s)
=== RUN   TestRelevantKittyOpts
--- PASS: TestRelevantKittyOpts (0.00s)
PASS
ok  	github.com/kovidgoyal/kitty/kittens/ssh	0.106s
=== RUN   TestDiskCache
--- PASS: TestDiskCache (0.04s)
PASS
ok  	github.com/kovidgoyal/kitty/tools/disk_cache	0.055s
FAIL
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
