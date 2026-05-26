From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 19:18:49 +0000
Message-ID: <524473.c4547797076@nixpkgs.nixlore.dev>
In-Reply-To: <524473@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#issuecomment-4547797076
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524473`
Commit: [`8e8b3841097fdb39da7eb96b5a38ea1a9425ae9d`](https://github.com/NixOS/nixpkgs/commit/8e8b3841097fdb39da7eb96b5a38ea1a9425ae9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e8b3841097fdb39da7eb96b5a38ea1a9425ae9d..pull/524473/head))
Merge: [`a79903fde90ace21fac98516f1c2f10234e6bee6`](https://github.com/NixOS/nixpkgs/commit/a79903fde90ace21fac98516f1c2f10234e6bee6)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/26469604064

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hyprmoncfg

---

hyprmoncfg
<pre>Building subPackage ./internal/apply
Building subPackage ./internal/buildinfo
Building subPackage ./internal/config
Building subPackage ./internal/daemon
Building subPackage ./internal/hypr
Building subPackage ./internal/lid
Building subPackage ./internal/profile
Building subPackage ./internal/tui
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/crmne/hyprmoncfg/internal/apply	0.211s
ok  	github.com/crmne/hyprmoncfg/internal/config	0.020s
ok  	github.com/crmne/hyprmoncfg/internal/daemon	0.036s
--- FAIL: TestMonitorsDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:103: Monitors returned error: failed to query Hyprland instances: fork/exec /tmp/TestMonitorsDiscoversInstanceWhenEnvMissing1858822656/001/hyprctl: no such file or directory
--- FAIL: TestSocket2PathDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:144: socket2Path returned error: failed to query Hyprland instances: fork/exec /tmp/TestSocket2PathDiscoversInstanceWhenEnvMissing443789793/001/hyprctl: no such file or directory
FAIL
FAIL	github.com/crmne/hyprmoncfg/internal/hypr	0.005s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hyprmoncfg

---

hyprmoncfg
<pre>Building subPackage ./internal/apply
Building subPackage ./internal/buildinfo
Building subPackage ./internal/config
Building subPackage ./internal/daemon
Building subPackage ./internal/hypr
Building subPackage ./internal/lid
Building subPackage ./internal/profile
Building subPackage ./internal/tui
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/crmne/hyprmoncfg/internal/apply	0.194s
ok  	github.com/crmne/hyprmoncfg/internal/config	0.011s
ok  	github.com/crmne/hyprmoncfg/internal/daemon	0.031s
--- FAIL: TestMonitorsDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:103: Monitors returned error: failed to query Hyprland instances: fork/exec /tmp/TestMonitorsDiscoversInstanceWhenEnvMissing1739853072/001/hyprctl: no such file or directory
--- FAIL: TestSocket2PathDiscoversInstanceWhenEnvMissing (0.00s)
    client_test.go:144: socket2Path returned error: failed to query Hyprland instances: fork/exec /tmp/TestSocket2PathDiscoversInstanceWhenEnvMissing3430805420/001/hyprctl: no such file or directory
FAIL
FAIL	github.com/crmne/hyprmoncfg/internal/hypr	0.004s
FAIL</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
