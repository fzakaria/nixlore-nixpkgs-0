From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.15.0 -> 0.16.0
Date: Sat, 07 Nov 2026 10:55:28 +0000
Message-ID: <583754.c6705893268@nixpkgs.nixlore.dev>
In-Reply-To: <583754@nixpkgs.nixlore.dev>
References: <583754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583754#issuecomment-6705893268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583754`
Commit: `26b2a60405fb59997256a1741974b5a349af435d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- waybar

---
### `aarch64-linux`

  ✅ 1 package built:

- waybar

---

waybar
<pre>[2026-11-07 10:54:32.529] [info] Including resource file: test/config/include-multi-2.json
[2026-11-07 10:54:32.529] [info] Including resource file: test/config/include-multi-3.json
[2026-11-07 10:54:32.529] [info] Including resource file: test/config/include-multi-3-0.json
[2026-11-07 10:54:32.535] [warning] Rule (.*) - (.*) - (.*) - Visual Studio Code skipped: matching takes too long
[2026-11-07 10:54:32.548] [warning] Rule (.*) - (.*) - (.*) - Visual Studio Code skipped: matching takes too long
[2026-11-07 10:54:32.555] [info] Using configuration file test/config/simple.json
[2026-11-07 10:54:32.555] [info] Using configuration file test/config/simple.json
[2026-11-07 10:54:32.555] [info] Using configuration file test/config/simple.json
[2026-11-07 10:54:33.687] [warning] Cmd 9541 is still running after SIGTERM, killing it

Summary of Failures:

3/3 waybar:utils    FAIL            6.85s   exit status 42

Ok:                2
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
