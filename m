From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 16:35:15 +0000
Message-ID: <589077.rc4588521897@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4588521897
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +A few reactions without an approval from a committer are not consensus.
> +A decision that counted only the people who were awake that day is not consensus.
> +The people who live with the decision, and the people who own the area, must be part of it.
> +
> +> [!NOTE]
> +> A position does not give authority over a disputed technical decision.
> +> This includes a position in the Steering Committee, in a team, and in the commit-bit delegation.
> +> Commit access is delegated trust to make changes that the project accepts.

```suggestion
> [!NOTE]
> A relevant position, such as membership in the nixpkgs team responsible for maintaining an affected package, or status as the upstream project maintainer, should be considered but does not grant sole authority.
> Neither commit-bit delegation nor SC membership give any authority over a disputed technical decision.
> Commit access is delegated trust to make changes that the project accepts.
> SC members should not micromanage individual technical decisions, even if individual members may contribute to the technical discussion as individuals.
```

I'd argue that _team_ membership _does_ give general authority to make decisions related to the packages that team is responsible for maintaining, even if it is not _sole_ authority.
