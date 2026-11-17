From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Tue, 17 Nov 2026 00:12:40 +0000
Message-ID: <589077.rc4593503245@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588448474@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588448474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4593503245
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +1. The affected area.
> +   The maintainers, the documentation team and the entries in [`ci/OWNERS`](./ci/OWNERS) know their area the best.
> +   Their judgement applies.
> +2. The committers as a group.
> +   Open a thread in the [`NixOS/nixpkgs-committers`](https://github.com/NixOS/nixpkgs-committers) repository and describe the disagreement.
> +   Keep the thread open for comments for at least one week.
> +   Write the decision in that repository, so that the next disagreement can refer to it.
> +3. The community team.

I don't think community/moderation team should be the step 3 in this process, if the disagreement is technical in nature. If the process is being followed, everyone is being civil, but the committers as a group can't find a satisfactory consensus and a step 3 is necessary, I think the SC (acting officially as a body, not as members offering their individual opinions) is constitutionally the correct decision-making body of last resort. Good to have a mention of the community/moderation team in the context of the next line, though, because somehow I suspect we will get called in for many of the cases that get to step 3.
