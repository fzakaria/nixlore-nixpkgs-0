From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyi: init at 1.0.23
Date: Wed, 26 Nov 2025 13:32:16 +0000
Message-ID: <460221.c3581343571@nixpkgs.nixlore.dev>
In-Reply-To: <460221@nixpkgs.nixlore.dev>
References: <460221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460221#issuecomment-3581343571
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#460221](https://github.com/NixOS/nixpkgs/pull/460221)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460221`
Commit: [`0a9055a4b41eb8af82a2764ee38e7ee49225e464`](https://github.com/NixOS/nixpkgs/commit/0a9055a4b41eb8af82a2764ee38e7ee49225e464) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a9055a4b41eb8af82a2764ee38e7ee49225e464..pull/460221/head))
Merge: [`0e3efac107594632ba20f4c1bba739631e5cb788`](https://github.com/NixOS/nixpkgs/commit/0e3efac107594632ba20f4c1bba739631e5cb788)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/19705095241

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- downkyi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- downkyi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- downkyi

---

Error logs: `x86_64-darwin`

downkyi
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6x30vs3s7ihqym5907l1y96b9imry9n4-DownKyi-1.0.23-osx-x64.dmg
error: mkdir
error: Illegal byte sequence
do not know how to unpack source archive /nix/store/6x30vs3s7ihqym5907l1y96b9imry9n4-DownKyi-1.0.23-osx-x64.dmg</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- downkyi

---

Error logs: `aarch64-darwin`

downkyi
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xs1nyvxav4syvqh1wnkp49wjshlwsf1p-DownKyi-1.0.23-osx-arm64.dmg
error: mkdir
error: Illegal byte sequence
do not know how to unpack source archive /nix/store/xs1nyvxav4syvqh1wnkp49wjshlwsf1p-DownKyi-1.0.23-osx-arm64.dmg</pre>
