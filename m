From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fixup leftover pixmaps references
Date: Mon, 09 Mar 2026 20:51:20 +0000
Message-ID: <498325.c4026834180@nixpkgs.nixlore.dev>
In-Reply-To: <498325@nixpkgs.nixlore.dev>
References: <498325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498325#issuecomment-4026834180
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498325`
Commit: `da2664296f1c3291d2a7dc116b0eba7f986aec4c`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gpsprune

  :white_check_mark: 1 package built:

- filen-desktop

---

Error logs: `aarch64-darwin`

gpsprune
<pre>Running phase: patchPhase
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
/nix/store/nssnpv7ghq4f1fdm41q304dmak5aanjv-stdenv-darwin/setup: line 1778: /nix/store/a93ar48vsxgf4d9fz6hiqc5d9wby3yfp-gpsprune-25/share/icons/hicolor/64x64/apps/gpsprune.png: No such file or directory</pre>
