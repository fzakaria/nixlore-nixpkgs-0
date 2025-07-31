From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 02:22:04 +0000
Message-ID: <429715.c3138356463@nixpkgs.nixlore.dev>
In-Reply-To: <429715@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#issuecomment-3138356463
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still need to figure out how to get this working, but it's building just fine. I see the UI's [desktop file/icon](https://github.com/PancakeTAS/lsfg-vk/tree/develop/ui/rsc) isn't being installed. May need to copy them in a `postInstall` phase.

## `nixpkgs-review` result for [#429715](https://github.com/NixOS/nixpkgs/pull/429715)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429715`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16637971996

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lsfg-vk
- lsfg-vk-ui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lsfg-vk
- lsfg-vk-ui
