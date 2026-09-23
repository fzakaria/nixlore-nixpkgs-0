From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.12.34 -> 8.12.36
Date: Wed, 23 Sep 2026 22:32:59 +0000
Message-ID: <566193.c5804057964@nixpkgs.nixlore.dev>
In-Reply-To: <566193@nixpkgs.nixlore.dev>
References: <566193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566193#issuecomment-5804057964
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566193`
Commit: `cc5a290915b860f0061e18432ffd38d12b0bb199`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- _1password-gui

---

_1password-gui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/agc75di43j4r56vwm0llnyrwhph6g4ks-1password-8.12.36.x64.tar.gz
source root is 1password-8.12.36.x64
setting SOURCE_DATE_EPOCH to timestamp 1788976243 of file &quot;1password-8.12.36.x64/install.sh&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;resources/1password.desktop&#x27;: No such file or directory</pre>
