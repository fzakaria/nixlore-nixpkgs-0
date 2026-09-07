From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: Add glycin-loaders to wrapper XDG_DATA_DIRS
Date: Mon, 07 Sep 2026 01:01:25 +0000
Message-ID: <555938.c5563567414@nixpkgs.nixlore.dev>
In-Reply-To: <555938@nixpkgs.nixlore.dev>
References: <555938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555938#issuecomment-5563567414
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555938`
Commit: `1d94e81d6419787e7451a4b9a5532b058667c380`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- collision

  :white_check_mark: 16 packages built:

- cinnamon-gsettings-overrides
- code-nautilus
- eiciel
- file-roller
- gnome-terminal
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- pantheon.file-roller-contract
- papers
- themechanger

---

collision
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Dependencies are satisfied
Building: gi-crystal
Error target gi-crystal failed to compile:
Unhandled exception: Arithmetic overflow (OverflowError)
  from /build/source/src/process/executable_path.cr:21 in &#x27;__crystal_raise_overflow&#x27;
  from /build/source/src/compiler/crystal/compiler.cr:217 in &#x27;default_workers_count&#x27;
  from /build/source/src/compiler/crystal.cr:11:1 in &#x27;__crystal_main&#x27;
  from /build/source/src/crystal/main.cr:129:5 in &#x27;main&#x27;
  from /build/source/src/crystal/system/unix/main.cr:10:3 in &#x27;main&#x27;
  from /nix/store/6wjykzqf6w3kzfhjc4z7dcd84j0dzsgm-glibc-2.42-84/lib/libc.so.6 in &#x27;??&#x27;
  from /nix/store/6wjykzqf6w3kzfhjc4z7dcd84j0dzsgm-glibc-2.42-84/lib/libc.so.6 in &#x27;__libc_start_main&#x27;
  from /nix/store/mcy9fsr8xpk1jbw8bwksgvjp0iqs6wmd-crystal-1.19.1/bin/crystal in &#x27;_start&#x27;
  from ???
</pre>
