From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: add missing sqlite dependency
Date: Sat, 07 Nov 2026 11:21:20 +0000
Message-ID: <584376.r5811898690@nixpkgs.nixlore.dev>
In-Reply-To: <584376@nixpkgs.nixlore.dev>
References: <584376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584376#pullrequestreview-5811898690
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we can merge this and take care of `LIBGIT2_NO_VENDOR` in another PR, there are more packages that still set it. I'll give my shot at a treewide PR for that.

Sorry for the confusion :sweat_smile:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584376`
Commit: `99566a60ff3b49b22626beb3968c90d77d32c769`

---
### `x86_64-linux`

  ✅ 1 package built:

- cargo-outdated

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
