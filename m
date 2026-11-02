From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 01:54:36 +0000
Message-ID: <581031.c6567210203@nixpkgs.nixlore.dev>
In-Reply-To: <581031@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#issuecomment-6567210203
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result with sandbox

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581031`
Commit: `fa13b4a99adab23b92750c6e4fc89e86c7bbca22`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- herdr-desktop

  ✅ 1 package built:

- herdr-core

---

herdr-desktop
<pre>Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 3 minutes 43 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-49658-276975997/ in /nix/store/p65531w39i28c47r6w3fy8c7cj5940as-herdr-desktop-0.1.10...
patching script interpreter paths in /nix/store/p65531w39i28c47r6w3fy8c7cj5940as-herdr-desktop-0.1.10
stripping (with command strip and flags -S) in /nix/store/p65531w39i28c47r6w3fy8c7cj5940as-herdr-desktop-0.1.10/bin /nix/store/p65531w39i28c47r6w3fy8c7cj5940as-herdr-desktop-0.1.10/Applications
making symlink relative: /nix/store/p65531w39i28c47r6w3fy8c7cj5940as-herdr-desktop-0.1.10/bin/herdr-app
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Successfully managed to find version 0.1.10 in the output of the command /nix/store/p65531w39i28c47r6w3fy8c7cj5940as-herdr-desktop-0.1.10/bin/herdr-app --version
herdr-app 0.1.10
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing</pre>
