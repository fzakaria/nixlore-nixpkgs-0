From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Mon, 29 Jun 2026 06:13:28 +0000
Message-ID: <536538.c4829516115@nixpkgs.nixlore.dev>
In-Reply-To: <536538@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#issuecomment-4829516115
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536538`
Commit: [`37aafd04aca9b355c1f601ec2938a2f20cb68399`](https://github.com/NixOS/nixpkgs/commit/37aafd04aca9b355c1f601ec2938a2f20cb68399) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37aafd04aca9b355c1f601ec2938a2f20cb68399..pull/536538/head))
Merge: [`9cdb236e2e9a4f8080c74c8e9e11dda5811d80b6`](https://github.com/NixOS/nixpkgs/commit/9cdb236e2e9a4f8080c74c8e9e11dda5811d80b6)

Triggered by @JamieMagee (1358764)
Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/28351273112/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 6 packages failed to build:

- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 6 packages failed to build:

- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
