From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 18:41:09 +0000
Message-ID: <485596.r3733236533@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#pullrequestreview-3733236533
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not only does this PR so far bypass the existing module maintainer and parties involved, it also shows a complete lack of context, prior and ongoing discussions and work.

I am thankful I somehow found this PR before merging, as otherwise this would have likely lead to an immediate revert.

I get that there are many different understandings of ownership in nixpkgs. But at an absolute minimum, please don't just ping pong PRs between you and your buddy without at least review requesting the existing `meta.maintainers`.

Major parts of this actively conflict with ongoing work, I am sorry.

I am blocking this as quasi co-maintainer of `nixos/gitea-actions-runner` alongside @mweinelt and on behalf of the Forgejo team (@adamcstephens, @bendlas, @christoph-heiss, @NyCodeGHG, @pyrox0, @tebriel).
