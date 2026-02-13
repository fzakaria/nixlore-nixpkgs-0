From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 1.6.4 -> 1.6.5
Date: Fri, 13 Feb 2026 08:12:55 +0000
Message-ID: <489826.c3895519036@nixpkgs.nixlore.dev>
In-Reply-To: <489826@nixpkgs.nixlore.dev>
References: <489826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489826#issuecomment-3895519036
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489826`
Commit: [`6485483e1bb3e0f5674a78c4a44e8be4e27481ec`](https://github.com/NixOS/nixpkgs/commit/6485483e1bb3e0f5674a78c4a44e8be4e27481ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6485483e1bb3e0f5674a78c4a44e8be4e27481ec..pull/489826/head))
Merge: [`249d156348ec8e74ccaeb9a49dfa58e2133144a2`](https://github.com/NixOS/nixpkgs/commit/249d156348ec8e74ccaeb9a49dfa58e2133144a2)

Logs: https://github.com/DuskyElf/nixpkgs-review-gha/actions/runs/21979244637

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vesktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- vesktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- vesktop

---

Error logs: `aarch64-darwin`

vesktop
<pre>
  • electron-builder  version=26.7.0 os=24.6.0
  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=40.1.0 arch=arm64 buildFromSource=false workspaceRoot=/nix/build/nix-4367-2650410973/source projectDir=./ appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=40.1.0 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/build/nix-4367-2650410973/source/Electron.app destination=/nix/build/nix-4367-2650410973/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=pnpm searchDir=/nix/build/nix-4367-2650410973/source
(node:7789) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • executing @electron/fuses  electronPath=dist/mac-arm64/vesktop.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=dist/mac-arm64/vesktop.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at processTicksAndRejections (node:internal/process/task_queues:89:21)</pre>
