From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] golazo: derivation improvements
Date: Wed, 18 Nov 2026 02:11:35 +0000
Message-ID: <582941.c6966907595@nixpkgs.nixlore.dev>
In-Reply-To: <582941@nixpkgs.nixlore.dev>
References: <582941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582941#issuecomment-6966907595
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582941`
Commit: `0c5c6a6affabd281714d5889c7299498d61f8abd`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- golazo

---

golazo
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/mx91j9wphzwgbcsxx10qi54vz7v1ln46-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/s477ymcdbpprj8jrnxrpp8a2cf4m17fk-0001-disable-update-flag.patch
patching file cmd/root.go
Hunk #1 FAILED at 124.
1 out of 1 hunk FAILED -- saving rejects to file cmd/root.go.rej</pre>
