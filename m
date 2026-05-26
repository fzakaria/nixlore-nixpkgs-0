From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 18:24:19 +0000
Message-ID: <524473.c4547345599@nixpkgs.nixlore.dev>
In-Reply-To: <524473@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#issuecomment-4547345599
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524473`
Commit: [`0aa3ffaa097af8d0b3f8e854cec08f09d4788d30`](https://github.com/NixOS/nixpkgs/commit/0aa3ffaa097af8d0b3f8e854cec08f09d4788d30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0aa3ffaa097af8d0b3f8e854cec08f09d4788d30..pull/524473/head))
Merge: [`6c25a412d6e4a810d9d008dab699d6b0b8649872`](https://github.com/NixOS/nixpkgs/commit/6c25a412d6e4a810d9d008dab699d6b0b8649872)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/26466824901

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprmoncfg

---

hyprmoncfg
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/crmne/hyprmoncfg/cmd/hyprmoncfg	[no test files]
?   	github.com/crmne/hyprmoncfg/cmd/hyprmoncfgd	[no test files]
ok  	github.com/crmne/hyprmoncfg/internal/apply	0.306s
?   	github.com/crmne/hyprmoncfg/internal/buildinfo	[no test files]
ok  	github.com/crmne/hyprmoncfg/internal/config	0.034s
ok  	github.com/crmne/hyprmoncfg/internal/daemon	0.049s
--- FAIL: TestMonitorsDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:103: Monitors returned error: failed to query Hyprland instances: fork/exec /tmp/TestMonitorsDiscoversInstanceWhenEnvMissing1568699702/001/hyprctl: no such file or directory
--- FAIL: TestSocket2PathDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:144: socket2Path returned error: failed to query Hyprland instances: fork/exec /tmp/TestSocket2PathDiscoversInstanceWhenEnvMissing3411990211/001/hyprctl: no such file or directory
FAIL
FAIL	github.com/crmne/hyprmoncfg/internal/hypr	0.008s
ok  	github.com/crmne/hyprmoncfg/internal/lid	0.012s
ok  	github.com/crmne/hyprmoncfg/internal/profile	0.008s
ok  	github.com/crmne/hyprmoncfg/internal/tui	1.103s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprmoncfg

---

hyprmoncfg
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/crmne/hyprmoncfg/cmd/hyprmoncfg	[no test files]
?   	github.com/crmne/hyprmoncfg/cmd/hyprmoncfgd	[no test files]
ok  	github.com/crmne/hyprmoncfg/internal/apply	0.268s
?   	github.com/crmne/hyprmoncfg/internal/buildinfo	[no test files]
ok  	github.com/crmne/hyprmoncfg/internal/config	0.014s
ok  	github.com/crmne/hyprmoncfg/internal/daemon	0.042s
--- FAIL: TestMonitorsDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:103: Monitors returned error: failed to query Hyprland instances: fork/exec /tmp/TestMonitorsDiscoversInstanceWhenEnvMissing169263429/001/hyprctl: no such file or directory
--- FAIL: TestSocket2PathDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:144: socket2Path returned error: failed to query Hyprland instances: fork/exec /tmp/TestSocket2PathDiscoversInstanceWhenEnvMissing3093402161/001/hyprctl: no such file or directory
FAIL
FAIL	github.com/crmne/hyprmoncfg/internal/hypr	0.004s
ok  	github.com/crmne/hyprmoncfg/internal/lid	0.006s
ok  	github.com/crmne/hyprmoncfg/internal/profile	0.008s
ok  	github.com/crmne/hyprmoncfg/internal/tui	1.091s
FAIL</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
