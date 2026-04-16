From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Download translations from release
Date: Thu, 16 Apr 2026 15:55:32 +0000
Message-ID: <491350.r4122355689@nixpkgs.nixlore.dev>
In-Reply-To: <491350@nixpkgs.nixlore.dev>
References: <491350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491350#pullrequestreview-4122355689
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it is worth it to have a way to override this release tarball 🤔
Perhaps putting it into `passthru` like immich?
https://github.com/NixOS/nixpkgs/blob/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9/pkgs/by-name/im/immich/package.nix#L234

Otherwise LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491350 --additional-package firefly-iii.tests`
Commit: `d2a0ac7ec1635fc79fb99a3dd881fc523a97ba47`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- firefly-iii
- firefly-iii.tests
