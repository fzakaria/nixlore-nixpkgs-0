From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.6.0 -> 6.7.0
Date: Wed, 15 Apr 2026 19:23:31 +0000
Message-ID: <509094.r4116249193@nixpkgs.nixlore.dev>
In-Reply-To: <509094@nixpkgs.nixlore.dev>
References: <509094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509094#pullrequestreview-4116249193
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- `aider-chat-full` is an [existing failure](https://hydra.nixos.org/job/nixpkgs/unstable/aider-chat-full.aarch64-darwin) on `aarch64-darwin`
- Given that we're not seeing any build regressions on `x86_64-linux` or `aarch64-darwin`, the GHA build results for this PR seem to be unreliable, and the upstream changelog looks pretty harmless, I'd say the risk of this breaking anything is pretty low.

Therefore I think this PR is good to go!

@sarahec Thanks for running nixpkgs-review on `aarch64-darwin`!

Reviewed-by: thunze <thunze@users.noreply.github.com>
