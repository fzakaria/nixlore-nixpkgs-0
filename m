From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] xaos: add darwin,aarch64 support
Date: Wed, 01 Jul 2026 13:38:12 +0000
Message-ID: <537427.c4855532579@nixpkgs.nixlore.dev>
In-Reply-To: <537427@nixpkgs.nixlore.dev>
References: <537427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537427#issuecomment-4855532579
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 537427`
Commit: [`63a03262cedb3e4c97c91af82ca6575adaae8099`](https://github.com/NixOS/nixpkgs/commit/63a03262cedb3e4c97c91af82ca6575adaae8099) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63a03262cedb3e4c97c91af82ca6575adaae8099..pull/537427/head))
Merge: [`d5a659f581499b64220c38f32e336c9379e98c2b`](https://github.com/NixOS/nixpkgs/commit/d5a659f581499b64220c38f32e336c9379e98c2b)

Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/28521393802

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xaos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xaos

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xaos

---

xaos
<pre>Running phase: qmakePrePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qmakePrePhase&quot; }
Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/sgh4q5hh0vf2fqw83xcvc2vvx9czfl0n-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation xaos-4.3.4: ERROR: pattern QMAKE_APPLE_DEVICE_ARCHS\ =\ x86_64\ arm64 doesn&#x27;t match anything in file &#x27;XaoS.pro&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xaos

---

xaos
<pre>Running phase: qmakePrePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qmakePrePhase&quot; }
Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/sgh4q5hh0vf2fqw83xcvc2vvx9czfl0n-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation xaos-4.3.4: ERROR: pattern QMAKE_APPLE_DEVICE_ARCHS\ =\ x86_64\ arm64 doesn&#x27;t match anything in file &#x27;XaoS.pro&#x27;</pre>
