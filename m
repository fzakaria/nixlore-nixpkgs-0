From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 22:48:26 +0000
Message-ID: <495956.c3987420011@nixpkgs.nixlore.dev>
In-Reply-To: <495956@nixpkgs.nixlore.dev>
References: <495956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495956#issuecomment-3987420011
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495956`
Commit: `c32a5f0793582aa66116b6dcd7dae09426de953f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- irpf

---

Error logs: `x86_64-linux`

irpf
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/aygfygpznh7a3id3gci0gr16q7yinp8n-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Archive:  lib/ppgd-icones-4.0.jar
checkdir:  cannot create extraction directory: /nix/store/nbfdrzazh8lj3paxdvfhi3pwhs513jsw-irpf-2025-1.7/share/icons/hicolor/64x64/apps
           No such file or directory</pre>
