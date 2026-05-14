From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open62541: 1.4.20 -> 1.5.8
Date: Thu, 14 May 2026 23:15:30 +0000
Message-ID: <486432.r4294133254@nixpkgs.nixlore.dev>
In-Reply-To: <486432@nixpkgs.nixlore.dev>
References: <486432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486432#pullrequestreview-4294133254
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

open62541pp is still failing because upstream has not yet ported to open62541 1.5.x. I would suggest to merge anyway, to get 1.5.x into the next nixpkgs 26.05. Otherwise, we'd get stuck on an old version.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `5ebe08a531762a2f9c19465d8c2fc4f5bc9795fc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- open62541pp

  :white_check_mark: 1 package built:

- open62541
