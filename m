From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: init at 0.18
Date: Wed, 18 Mar 2026 11:32:34 +0000
Message-ID: <500994.c4081765180@nixpkgs.nixlore.dev>
In-Reply-To: <500994@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994#issuecomment-4081765180
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500994`
Commit: [`0b244643f6dea9786e25df1de2cca0b7f0bbdf6b`](https://github.com/NixOS/nixpkgs/commit/0b244643f6dea9786e25df1de2cca0b7f0bbdf6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b244643f6dea9786e25df1de2cca0b7f0bbdf6b..pull/500994/head))
Merge: [`81f62057cedd397b9402c3ac5cd784e661291806`](https://github.com/NixOS/nixpkgs/commit/81f62057cedd397b9402c3ac5cd784e661291806)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/23242470098

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yubiswitch

---

Error logs: `x86_64-darwin`

yubiswitch
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6vfa6sq3b10hckx1gxgyapp2dhspwry3-yubiswitch_0.18.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/6vfa6sq3b10hckx1gxgyapp2dhspwry3-yubiswitch_0.18.dmg</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yubiswitch

---

Error logs: `aarch64-darwin`

yubiswitch
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6vfa6sq3b10hckx1gxgyapp2dhspwry3-yubiswitch_0.18.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/6vfa6sq3b10hckx1gxgyapp2dhspwry3-yubiswitch_0.18.dmg</pre>
