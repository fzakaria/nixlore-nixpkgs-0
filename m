From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voiceio: init at 1.18.3
Date: Fri, 13 Nov 2026 14:02:02 +0000
Message-ID: <587500.c6855151800@nixpkgs.nixlore.dev>
In-Reply-To: <587500@nixpkgs.nixlore.dev>
References: <587500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587500#issuecomment-6855151800
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. Two points:

1. On the policy: the [transparency section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency) requires disclosure of non-trivial automation use, and the [accountability section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#accountability) requires a responsible person in the loop. It does not prohibit AI-assisted contributions that meet those requirements. This contribution is human-directed by @trvorth, who is accountable for it and reviews it before submission.

2. On disclosure: you're right that it is incomplete. The PR body lacked a separate disclosure statement, and two commits lack `Assisted-by:` trailers. I will correct both and open a fresh PR with complete, accurate disclosure.

On #581164 and #581201: those are from unrelated accounts (`kazuyaroz`, `kosoyyagent`) and are not this contributor's PRs.

#586055 was auto-closed by the force-push during the requested squash; the same squashed tree is in #587500.
