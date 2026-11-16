From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 16:29:11 +0000
Message-ID: <589077.rc4588448474@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4588448474
X-GitHub-Login: niklaskorz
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

Both [our website](https://nixos.org/community/teams/moderation/) and the [Github org](https://github.com/orgs/NixOS/teams/moderation) refer to this as the moderation team. To avoid confusion, it might be good to clarify they are the same thing here.

```suggestion
3. The community/moderation team.
```
