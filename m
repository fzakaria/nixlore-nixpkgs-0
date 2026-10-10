From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hiprompt-gtk: init at 0.10
Date: Sat, 10 Oct 2026 16:55:33 +0000
Message-ID: <572532.r5479956638@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532#pullrequestreview-5479956638
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build for me.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572532`
Commit: `eefc7c02a0cc5709c44170cb9133a3262deb36b2`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- hiprompt-gtk

  ✅ 3 packages built:

- hareThirdParty.hare-gi
- hareThirdParty.hare-gtk4-layer-shell
- hareThirdParty.hare-adwaita

---

hiprompt-gtk
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
Package gio-2.0 was not found in the pkg-config search path.
Perhaps you should add the directory containing `gio-2.0.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;gio-2.0&#x27; found
\
	--sourcedir=res \
	--generate-source \
	--target=res/res.c \
	res/res.xml
/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash: line 2: --sourcedir=res: command not found
make: *** [Makefile:34: res/res.c] Error 127</pre>
