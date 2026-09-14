From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mox: 0.0.15 -> 0.0.17
Date: Mon, 14 Sep 2026 08:38:19 +0000
Message-ID: <554864.c5661282263@nixpkgs.nixlore.dev>
In-Reply-To: <554864@nixpkgs.nixlore.dev>
References: <554864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554864#issuecomment-5661282263
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#554864](https://github.com/NixOS/nixpkgs/pull/554864)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 554864`
Commit: [`f9663f4148cc4daa73dd8c2db1e783889cb21bff`](https://github.com/NixOS/nixpkgs/commit/f9663f4148cc4daa73dd8c2db1e783889cb21bff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9663f4148cc4daa73dd8c2db1e783889cb21bff..pull/554864/head))
Merge: [`678127483e716b5b7bd2445a485ebc622ec47fc0`](https://github.com/NixOS/nixpkgs/commit/678127483e716b5b7bd2445a485ebc622ec47fc0)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/34822739459

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mox

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mox

---

Error logs: `aarch64-darwin`

mox
<pre>Building subPackage ./webaccount
Building subPackage ./webadmin
Building subPackage ./webapi
Building subPackage ./webapisrv
Building subPackage ./webauth
Building subPackage ./webhook
Building subPackage ./webmail
Building subPackage ./webops
Building subPackage ./website
package github.com/mjl-/mox/website: build constraints exclude all Go files in /nix/build/nix-10647-2261475791/source/website
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/mjl-/mox	0.468s
ok  	github.com/mjl-/mox/autotls	0.013s
ok  	github.com/mjl-/mox/config	0.011s
--- FAIL: TestDial (0.00s)
    dane_test.go:103: listen for test server: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/mjl-/mox/dane	0.012s
FAIL</pre>
