From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Wed, 06 May 2026 13:17:09 +0000
Message-ID: <467929.r4236345934@nixpkgs.nixlore.dev>
In-Reply-To: <467929@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#pullrequestreview-4236345934
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look fine, and it seems to work on my machine ^^

Only suggestion is to add `passthru.updateScript = nix-update-script { };` so that it could be auto-updated easily.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467929`
Commit: `586403ae45f399626084617b9658d4a44f761bc7`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shiru

Reviewed-by: coolGi69 <coolGi69@users.noreply.github.com>
