From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app-unwrapped: 0.10.26 -> 0.10.27, adopt
Date: Sat, 24 Jan 2026 09:41:45 +0000
Message-ID: <483254.r3701118484@nixpkgs.nixlore.dev>
In-Reply-To: <483254@nixpkgs.nixlore.dev>
References: <483254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483254#pullrequestreview-3701118484
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM. I'm not really sure if this needs another maintainer, but since you are employed there, it's fine I guess. Only a little nitpick, I'd separate the update and the commit where you add yourself as a maintainer. Since older versions are now blocked from the API we should definitely `backport` this to the stable branch.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483254`
Commit: `0a841f10909775d7aa19313684f3308cf2f44638`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- modrinth-app
- modrinth-app-unwrapped
- nixpkgs-manual

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
