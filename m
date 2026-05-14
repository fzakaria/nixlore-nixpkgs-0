From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Thu, 14 May 2026 23:57:50 +0000
Message-ID: <504192.r4294290539@nixpkgs.nixlore.dev>
In-Reply-To: <504192@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#pullrequestreview-4294290539
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Well turns out 0.8.0 requires rust 1.95 which is not yet packaged it seems. Therefore i think it makes sense to stick to 0.7.0 for now until rust 1.95 is packaged!

@nanoyaki see https://github.com/NixOS/nixpkgs/pull/510674, which is already in staging-next and will be present in NixOS 26.05 according to the [schedule](https://github.com/NixOS/nixpkgs/issues/503391).

So we can merge 0.7.0 now, and then update to 0.8.0 and backport after branch-off.

---

LGTM, thank you for all the changes and sorry for being so picky 😅

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504192`
Commit: `0b46bb1b0a911fe005aee954f54459708733c148`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- phpantom-lsp

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
