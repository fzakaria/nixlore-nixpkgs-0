From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plezy: add opt-in workaround for aarch64-linux 16K page size bug
Date: Thu, 14 May 2026 17:34:52 +0000
Message-ID: <519986.r4292083058@nixpkgs.nixlore.dev>
In-Reply-To: <519986@nixpkgs.nixlore.dev>
References: <519986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519986#pullrequestreview-4292083058
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519986 --extra-nixpkgs-config '{
    packageOverrides = pkgs: {
      plezy = pkgs.plezy.override { use16kPagesizeWorkaround = true; };
    };
  }' --package plezy`
Commit: `3a43b7e82e693b02acd6dd970692f232556bef6d`

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plezy

Reviewed-by: MiniHarinn <MiniHarinn@users.noreply.github.com>
