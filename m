From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxWithExtpack: refactor to avoid rebuilding virtualbox
Date: Mon, 09 Feb 2026 19:48:07 +0000
Message-ID: <488807.c3873507606@nixpkgs.nixlore.dev>
In-Reply-To: <488807@nixpkgs.nixlore.dev>
References: <488807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488807#issuecomment-3873507606
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488807 -p nixosTests.virtualbox`
Commit: [`69d0a31b50d468163e7f9c8f8066b91b54245fe8`](https://github.com/NixOS/nixpkgs/commit/69d0a31b50d468163e7f9c8f8066b91b54245fe8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69d0a31b50d468163e7f9c8f8066b91b54245fe8..pull/488807/head))
Merge: [`542b5069a2c125149a3c00e4de717d00d05e4bc9`](https://github.com/NixOS/nixpkgs/commit/542b5069a2c125149a3c00e4de717d00d05e4bc9)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/21835047790

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- nixosTests.virtualbox.headless
- nixosTests.virtualbox.host-usb-permissions
- nixosTests.virtualbox.net-hostonlyif
- nixosTests.virtualbox.simple-cli
- nixosTests.virtualbox.simple-gui
- nixosTests.virtualbox.systemd-detect-virt
