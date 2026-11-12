From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: use pnpm fetcherVersion 5
Date: Thu, 12 Nov 2026 12:43:02 +0000
Message-ID: <587154.c6823923346@nixpkgs.nixlore.dev>
In-Reply-To: <587154@nixpkgs.nixlore.dev>
References: <587154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587154#issuecomment-6823923346
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, darwin still fails because of the sed problem...

## :x: `nixpkgs-review` result for [#587154](https://github.com/NixOS/nixpkgs/pull/587154)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 587154`
Commit: [`df94e99e2c0818fefadbe94dbffc02b3c9697489`](https://github.com/NixOS/nixpkgs/commit/df94e99e2c0818fefadbe94dbffc02b3c9697489) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df94e99e2c0818fefadbe94dbffc02b3c9697489..pull/587154/head))
Merge: [`dc0783a486687103a3462c0853a9d1b11f41ed18`](https://github.com/NixOS/nixpkgs/commit/dc0783a486687103a3462c0853a9d1b11f41ed18)

Logs: https://github.com/diogotcorreia/nixpkgs-review-gha/actions/runs/43213609205/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- etherpad-lite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- etherpad-lite

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- etherpad-lite
