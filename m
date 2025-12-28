From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: fix wrapper
Date: Sun, 28 Dec 2025 16:18:43 +0000
Message-ID: <474826.c3694861713@nixpkgs.nixlore.dev>
In-Reply-To: <474826@nixpkgs.nixlore.dev>
References: <474826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474826#issuecomment-3694861713
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474826`
Commit: [`7d30c36bc96ee47718911cf7bd2f1a609835d32b`](https://github.com/NixOS/nixpkgs/commit/7d30c36bc96ee47718911cf7bd2f1a609835d32b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d30c36bc96ee47718911cf7bd2f1a609835d32b..pull/474826/head))
Merge: [`708d2f24937900be0f2b6b833f04233bfecbebc1`](https://github.com/NixOS/nixpkgs/commit/708d2f24937900be0f2b6b833f04233bfecbebc1)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20556274089

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rakudo
- zef

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rakudo
- zef

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zef

  :white_check_mark: 1 package built:

- rakudo

---

Error logs: `x86_64-darwin`

zef
<pre>no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
===SORRY!=== Error while compiling /nix/build/nix-34137-1371949366/source/./bin/zef
===SORRY!=== Error while compiling /nix/build/nix-34137-1371949366/source/lib/Zef/CLI.rakumod (Zef::CLI)
===SORRY!=== Error while compiling /nix/build/nix-34137-1371949366/source/lib/Zef/Client.rakumod (Zef::Client)
===SORRY!=== Error while compiling /nix/build/nix-34137-1371949366/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
An exception X::AdHoc occurred while evaluating a BEGIN:
Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
at /nix/build/nix-34137-1371949366/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):175
Exception details:
  Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
    in code  at /nix/build/nix-34137-1371949366/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem) line 175

at /nix/build/nix-34137-1371949366/source/lib/Zef/Client.rakumod (Zef::Client):7

at /nix/build/nix-34137-1371949366/source/lib/Zef/CLI.rakumod (Zef::CLI):3

at /nix/build/nix-34137-1371949366/source/./bin/zef:3</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zef

  :white_check_mark: 1 package built:

- rakudo

---

Error logs: `aarch64-darwin`

zef
<pre>no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
===SORRY!=== Error while compiling /nix/build/nix-46561-2403642971/source/./bin/zef
===SORRY!=== Error while compiling /nix/build/nix-46561-2403642971/source/lib/Zef/CLI.rakumod (Zef::CLI)
===SORRY!=== Error while compiling /nix/build/nix-46561-2403642971/source/lib/Zef/Client.rakumod (Zef::Client)
===SORRY!=== Error while compiling /nix/build/nix-46561-2403642971/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
An exception X::AdHoc occurred while evaluating a BEGIN:
Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
at /nix/build/nix-46561-2403642971/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):175
Exception details:
  Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
    in code  at /nix/build/nix-46561-2403642971/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem) line 175

at /nix/build/nix-46561-2403642971/source/lib/Zef/Client.rakumod (Zef::Client):7

at /nix/build/nix-46561-2403642971/source/lib/Zef/CLI.rakumod (Zef::CLI):3

at /nix/build/nix-46561-2403642971/source/./bin/zef:3</pre>
