From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: 2025.12 -> 2026.02
Date: Mon, 16 Mar 2026 01:51:39 +0000
Message-ID: <499054.c4064551079@nixpkgs.nixlore.dev>
In-Reply-To: <499054@nixpkgs.nixlore.dev>
References: <499054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499054#issuecomment-4064551079
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499054`
Commit: [`a7c8060a62654e56dc3ee777a57bf0ac1db53fbc`](https://github.com/NixOS/nixpkgs/commit/a7c8060a62654e56dc3ee777a57bf0ac1db53fbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7c8060a62654e56dc3ee777a57bf0ac1db53fbc..pull/499054/head))
Merge: [`1218f831c1cb5162b9682cba75271422b5e9194f`](https://github.com/NixOS/nixpkgs/commit/1218f831c1cb5162b9682cba75271422b5e9194f)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23124318323

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- moarvm
- nqp
- rakudo
- zef

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- moarvm
- nqp
- rakudo
- zef

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zef

  :white_check_mark: 3 packages built:

- moarvm
- nqp
- rakudo

---

Error logs: `x86_64-darwin`

zef
<pre>no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
===SORRY!=== Error while compiling /nix/build/nix-6404-384853660/source/./bin/zef
===SORRY!=== Error while compiling /nix/build/nix-6404-384853660/source/lib/Zef/CLI.rakumod (Zef::CLI)
===SORRY!=== Error while compiling /nix/build/nix-6404-384853660/source/lib/Zef/Client.rakumod (Zef::Client)
===SORRY!=== Error while compiling /nix/build/nix-6404-384853660/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
An exception X::AdHoc occurred while evaluating a BEGIN:
Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
at /nix/build/nix-6404-384853660/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):175
Exception details:
  Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
    in code  at /nix/build/nix-6404-384853660/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem) line 175

at /nix/build/nix-6404-384853660/source/lib/Zef/Client.rakumod (Zef::Client):7

at /nix/build/nix-6404-384853660/source/lib/Zef/CLI.rakumod (Zef::CLI):3

at /nix/build/nix-6404-384853660/source/./bin/zef:3</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zef

  :white_check_mark: 3 packages built:

- moarvm
- nqp
- rakudo

---

Error logs: `aarch64-darwin`

zef
<pre>no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
===SORRY!=== Error while compiling /nix/build/nix-42701-2054846232/source/./bin/zef
===SORRY!=== Error while compiling /nix/build/nix-42701-2054846232/source/lib/Zef/CLI.rakumod (Zef::CLI)
===SORRY!=== Error while compiling /nix/build/nix-42701-2054846232/source/lib/Zef/Client.rakumod (Zef::Client)
===SORRY!=== Error while compiling /nix/build/nix-42701-2054846232/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
An exception X::AdHoc occurred while evaluating a BEGIN:
Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
at /nix/build/nix-42701-2054846232/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):175
Exception details:
  Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
    in code  at /nix/build/nix-42701-2054846232/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem) line 175

at /nix/build/nix-42701-2054846232/source/lib/Zef/Client.rakumod (Zef::Client):7

at /nix/build/nix-42701-2054846232/source/lib/Zef/CLI.rakumod (Zef::CLI):3

at /nix/build/nix-42701-2054846232/source/./bin/zef:3</pre>
