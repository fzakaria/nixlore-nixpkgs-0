From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Tue, 17 Nov 2026 00:05:55 +0000
Message-ID: <589077.rc4593452978@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588407975@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588407975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4593452978
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +  Explain the problem, and refer to this section.
> +  Give the author and the reviewers of the original change at least 24 hours to answer.
> +  Wait a little longer when the original change is old and it has many reviews.
> +  Do not revert a change to the documentation or to the policy on the same day.
> +
> +> [!TIP]
> +> The area that the change affects makes the decision.
> +> The rank of the person who reverts does not give authority over this decision.

Perhaps this?

```suggestion
> In general, the people closest to the area affected by the change make the decision.
> NixOS leadership roles not related to the area affected by the change do not give authority over this decision, unless there is nobody closer who can make the decision.
```
