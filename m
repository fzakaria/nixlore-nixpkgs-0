From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zepp-simulator: 2.0.2 -> 2.1.1
Date: Sun, 12 Jul 2026 14:53:14 +0000
Message-ID: <540794.c4951612314@nixpkgs.nixlore.dev>
In-Reply-To: <540794@nixpkgs.nixlore.dev>
References: <540794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540794#issuecomment-4951612314
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540794`
Commit: `598cd3d98e9778d2f09732ea1a7134fa41ee04a3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zepp-simulator

---

Error logs: `x86_64-linux`

zepp-simulator
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yd92w6k6vvhkvkvxnb4bz4ppnmlk2h81-simulator_2.1.1_linux_amd64.deb
source root is root
setting SOURCE_DATE_EPOCH to timestamp 1775789939 of file &quot;root/usr/share/doc/simulator/changelog.gz&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/fblsp2jsi8i6km9bwyqz3x4xlpl45wl2-0001-force_qemu_x11.patch
patching file opt/simulator/resources/firmware/start_qemu.sh
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/store/sg7xjcivmh51ckjdr7bjik3lghd8kjax-stdenv-linux/setup: line 1802: asar: command not found</pre>
