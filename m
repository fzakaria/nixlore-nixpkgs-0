From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mozillavpn: 2.40.1 -> 2.41.0
Date: Fri, 11 Dec 2026 02:49:14 +0000
Message-ID: <600593.c7608034440@nixpkgs.nixlore.dev>
In-Reply-To: <600593@nixpkgs.nixlore.dev>
References: <600593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600593#issuecomment-7608034440
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600593`
Commit: `07377a1909ed5e32b86f66830687ca852e707758`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mozillavpn

---

mozillavpn
<pre>Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/sbin /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/libexec /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/Applications
wrapping /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/socksproxy
wrapping /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/mozillavpn-obfuscator
wrapping /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/mozillavpn
shrinking RPATHs of ELF executables and libraries in /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0
shrinking /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/.socksproxy-wrapped
shrinking /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/socksproxy
shrinking /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/.mozillavpn-obfuscator-wrapped
shrinking /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/mozillavpn-obfuscator
shrinking /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/.mozillavpn-wrapped
shrinking /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin/mozillavpn
checking for references to /build/ in /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0...
patching script interpreter paths in /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0
stripping (with command strip and flags -S -p) in  /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/lib /nix/store/f17cd07v5qy0r5sxqqhf2hpzz847zah6-mozillavpn-2.41.0/bin
Running phase: postPatchMkspecs
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;postPatchMkspecs&quot; }</pre>
