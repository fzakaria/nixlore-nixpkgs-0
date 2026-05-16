From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 14.4.2 -> 14.5.0
Date: Sat, 16 May 2026 22:03:12 +0000
Message-ID: <501931.c4468337188@nixpkgs.nixlore.dev>
In-Reply-To: <501931@nixpkgs.nixlore.dev>
References: <501931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501931#issuecomment-4468337188
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501931`
Commit: `2d6ccc91a0201d26d7d0f221d9cb931d4f7a63e3`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mediathekview

---

Error logs: `aarch64-darwin`

mediathekview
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
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /private/tmp/nix-build-mediathekview-14.5.0.drv-0/ in /nix/store/myaffs6ykg5aiflvrvpj9zzgcjjs61d9-mediathekview-14.5.0...
patching script interpreter paths in /nix/store/myaffs6ykg5aiflvrvpj9zzgcjjs61d9-mediathekview-14.5.0
stripping (with command strip and flags -S) in  /nix/store/myaffs6ykg5aiflvrvpj9zzgcjjs61d9-mediathekview-14.5.0/lib /nix/store/myaffs6ykg5aiflvrvpj9zzgcjjs61d9-mediathekview-14.5.0/bin
making symlink relative: /nix/store/myaffs6ykg5aiflvrvpj9zzgcjjs61d9-mediathekview-14.5.0/bin/MediathekView
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }</pre>
