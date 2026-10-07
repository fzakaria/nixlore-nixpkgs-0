From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/github-script:_only_trigger_Maintainers_elig?= =?utf-8?q?ible_to_merge_message_=E2=80=A6?=
Date: Wed, 07 Oct 2026 14:42:01 +0000
Message-ID: <566539.r5444015407@nixpkgs.nixlore.dev>
In-Reply-To: <566539@nixpkgs.nixlore.dev>
References: <566539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566539#pullrequestreview-5444015407
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebased for conflicts and addressed my [latest feedback](https://github.com/NixOS/nixpkgs/pull/566539#pullrequestreview-5443868688).

I extracted `evalChecklist()` to reuse the same checklist-chcking logic before and after adding user-specific checks.

The `userAgnosticResult` is then used to determine which 'tip' wording is needed when listing `eligible` users.

@jackrosenberg would be great to get your ACK on the updated approach.  
@mdaniels5757 would be great to have your review, so I'm not self-reviewing.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
