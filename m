From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 10:21:42 +0000
Message-ID: <589077.rc4612321293@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4612321293
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +### No revert wars
> +[no-revert-wars]: #no-revert-wars
> +
> +A revert of a revert must state what changed since the original revert.
> +It must also refer to this section.
> +This rule does not apply to a mechanical revert-of-revert in [Reverting changes][revert].
> +The revert of a revert requires an approval from a person who is not part of the disagreement.
> +Do not self-merge it.

This feels a bit overly prescriptive to me. I'd be happy with these being general guidelines that can be deviated from with good reason, but I'm not super comfortable with them being red lines. I don't think this is a scenario where we need immutable rules; if people aren't acting in good faith (including not following guidelines without good reason), we already have the tools to address that.
