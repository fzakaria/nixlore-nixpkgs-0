From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxWithExtpack: refactor to avoid rebuilding virtualbox
Date: Tue, 10 Feb 2026 01:48:58 +0000
Message-ID: <488807.c3874860667@nixpkgs.nixlore.dev>
In-Reply-To: <488807@nixpkgs.nixlore.dev>
References: <488807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488807#issuecomment-3874860667
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488807 -p nixosTests.virtualbox`
Commit: [`c55a9f81b3eb4b052d395342d067c09687b890fe`](https://github.com/NixOS/nixpkgs/commit/c55a9f81b3eb4b052d395342d067c09687b890fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c55a9f81b3eb4b052d395342d067c09687b890fe..pull/488807/head))
Merge: [`52dfbda34951b6cf081298e67298ca17eee545b2`](https://github.com/NixOS/nixpkgs/commit/52dfbda34951b6cf081298e67298ca17eee545b2)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/21846788494

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- nixosTests.virtualbox.headless
- nixosTests.virtualbox.host-usb-permissions
- nixosTests.virtualbox.net-hostonlyif
- nixosTests.virtualbox.simple-cli
- nixosTests.virtualbox.simple-gui
- nixosTests.virtualbox.systemd-detect-virt
