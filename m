From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.7.0 -> 1.8.0
Date: Thu, 12 Mar 2026 12:53:17 +0000
Message-ID: <499146.c4046534860@nixpkgs.nixlore.dev>
In-Reply-To: <499146@nixpkgs.nixlore.dev>
References: <499146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499146#issuecomment-4046534860
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499146`
Commit: [`7ac877bd8555bf72a520b1b16cbac5b8f7afffbc`](https://github.com/NixOS/nixpkgs/commit/7ac877bd8555bf72a520b1b16cbac5b8f7afffbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ac877bd8555bf72a520b1b16cbac5b8f7afffbc..pull/499146/head))
Merge: [`e6e3af50477c435e2a26747583f7bcaf730fe98f`](https://github.com/NixOS/nixpkgs/commit/e6e3af50477c435e2a26747583f7bcaf730fe98f)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/23002447684

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

Error logs: `x86_64-darwin`

feishin
<pre>npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;only-built-dependencies&quot;. This will stop working in the next major version of npm.
\  • electron-builder  version=26.8.2 os=24.6.0
  • loaded configuration  file=/nix/build/nix-4123-3776895449/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=darwin arch=x64 electron=39.7.0 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/build/nix-4123-3776895449/source/Electron.app destination=/nix/build/nix-4123-3776895449/source/dist/mac/Electron.app
  • searching for node modules  pm=pnpm searchDir=/nix/build/nix-4123-3776895449/source
(node:16601) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • missing optional dependencies  dependencies=[&quot;@types/trusted-types@2.0.7&quot;]
  • dependency not found on disk  dependencies=[&quot;abstract-socket@2.1.1&quot;,&quot;nan@2.22.2&quot;,&quot;bindings@1.5.0&quot;,&quot;file-uri-to-path@1.0.0&quot;]
  • signing         file=dist/mac/Feishin.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at processTicksAndRejections (node:internal/process/task_queues:89:21)
\</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

Error logs: `aarch64-darwin`

feishin
<pre>npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;only-built-dependencies&quot;. This will stop working in the next major version of npm.
\  • electron-builder  version=26.8.2 os=24.6.0
  • loaded configuration  file=/nix/build/nix-2906-3043912728/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=darwin arch=arm64 electron=39.7.0 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/build/nix-2906-3043912728/source/Electron.app destination=/nix/build/nix-2906-3043912728/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=pnpm searchDir=/nix/build/nix-2906-3043912728/source
(node:11685) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • missing optional dependencies  dependencies=[&quot;@types/trusted-types@2.0.7&quot;]
  • dependency not found on disk  dependencies=[&quot;abstract-socket@2.1.1&quot;,&quot;nan@2.22.2&quot;,&quot;bindings@1.5.0&quot;,&quot;file-uri-to-path@1.0.0&quot;]
  • signing         file=dist/mac-arm64/Feishin.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at processTicksAndRejections (node:internal/process/task_queues:89:21)
\</pre>
