From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin: 29.0 -> 32.1
Date: Fri, 27 Nov 2026 00:23:37 +0000
Message-ID: <591834.c7206422506@nixpkgs.nixlore.dev>
In-Reply-To: <591834@nixpkgs.nixlore.dev>
References: <591834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591834#issuecomment-7206422506
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine now after branch-off.

@gruve-p you're probably more familiar with the upstream project, do you think this should be backported? i.e., does it contain breaking changes? Or would it be exempt from the rule because it always needs to be up-to-date? I have no idea how crypto works, so I cannot make the assessment myself.

Removing the label while we figure this out. I'd be tempted to backport since this fixes a build failure, but no idea if there is an easier fix that does not entail breaking changes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591834 --tests`
Commit: `22e37b7d8a52672825b3cf6753a6a91506b6acf5`

---
### `x86_64-linux`

  ✅ 2 packages built:

- groestlcoind
- groestlcoin
