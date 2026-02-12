From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waves: init at 0.1.41
Date: Thu, 12 Feb 2026 06:40:02 +0000
Message-ID: <489484.c3888965515@nixpkgs.nixlore.dev>
In-Reply-To: <489484@nixpkgs.nixlore.dev>
References: <489484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489484#issuecomment-3888965515
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489484`
Commit: `d50bf787f4fb56fe7ce7107b0c6074f7719e98cf`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- waves

---

Error logs: `aarch64-darwin`

waves
<pre>Building subPackage ./internal/ui/playerbar
Building subPackage ./internal/ui/popup
Building subPackage ./internal/ui/queuepanel
Building subPackage ./internal/ui/render
Building subPackage ./internal/ui/scanreport
Building subPackage ./internal/ui/similarartists
Building subPackage ./internal/ui/statepopup
Building subPackage ./internal/ui/styles
Building subPackage ./internal/ui/testutil
Building subPackage ./internal/ui/textinput
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/llehouerou/waves/internal/albumpreset	0.164s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/var/nix/builds/nix-27874-1252261216/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/llehouerou/waves/internal/app	0.231s
FAIL</pre>
