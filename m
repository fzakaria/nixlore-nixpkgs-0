From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rakudo: 2025.06 -> 2025.12
Date: Thu, 25 Dec 2025 13:50:36 +0000
Message-ID: <453309.c3691460958@nixpkgs.nixlore.dev>
In-Reply-To: <453309@nixpkgs.nixlore.dev>
References: <453309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453309#issuecomment-3691460958
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453309`
Commit: [`81c6b1cd8eb75bb50c009c220a789e29314f2ca8`](https://github.com/NixOS/nixpkgs/commit/81c6b1cd8eb75bb50c009c220a789e29314f2ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81c6b1cd8eb75bb50c009c220a789e29314f2ca8..pull/453309/head))
Merge: [`75e93af353152a076be5c31835ccef0e94449e59`](https://github.com/NixOS/nixpkgs/commit/75e93af353152a076be5c31835ccef0e94449e59)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20505848354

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
===SORRY!=== Error while compiling /nix/build/nix-63339-734929178/source/./bin/zef
===SORRY!=== Error while compiling /nix/build/nix-63339-734929178/source/lib/Zef/CLI.rakumod (Zef::CLI)
===SORRY!=== Error while compiling /nix/build/nix-63339-734929178/source/lib/Zef/Client.rakumod (Zef::Client)
===SORRY!=== Error while compiling /nix/build/nix-63339-734929178/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
An exception X::AdHoc occurred while evaluating a BEGIN:
Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
at /nix/build/nix-63339-734929178/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):175
Exception details:
  Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
    in code  at /nix/build/nix-63339-734929178/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem) line 175

at /nix/build/nix-63339-734929178/source/lib/Zef/Client.rakumod (Zef::Client):7

at /nix/build/nix-63339-734929178/source/lib/Zef/CLI.rakumod (Zef::CLI):3

at /nix/build/nix-63339-734929178/source/./bin/zef:3</pre>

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
===SORRY!=== Error while compiling /nix/build/nix-7619-38014750/source/./bin/zef
===SORRY!=== Error while compiling /nix/build/nix-7619-38014750/source/lib/Zef/CLI.rakumod (Zef::CLI)
===SORRY!=== Error while compiling /nix/build/nix-7619-38014750/source/lib/Zef/Client.rakumod (Zef::Client)
===SORRY!=== Error while compiling /nix/build/nix-7619-38014750/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
An exception X::AdHoc occurred while evaluating a BEGIN:
Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
at /nix/build/nix-7619-38014750/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):175
Exception details:
  Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
    in code  at /nix/build/nix-7619-38014750/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem) line 175

at /nix/build/nix-7619-38014750/source/lib/Zef/Client.rakumod (Zef::Client):7

at /nix/build/nix-7619-38014750/source/lib/Zef/CLI.rakumod (Zef::CLI):3

at /nix/build/nix-7619-38014750/source/./bin/zef:3</pre>
