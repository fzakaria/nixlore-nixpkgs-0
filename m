From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:39:36 +0000
Message-ID: <589077.rc4589263639@nixpkgs.nixlore.dev>
In-Reply-To: <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.patch.333331de9dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589263639
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +> If a change works as it was reviewed, and you are not in agreement with it, do not revert it.
> +> Refer to [When committers disagree][merge-disagreement].
> +
> +A revert is justified in the following cases:
> +
> +- The change breaks evaluation, a build, or a NixOS test.
> +- The change breaks the channels or Hydra, or it blocks CI for other contributors.
> +- The change introduces a security exposure.

I wonder if a sentence around "consulting the security team on dispute" makes sense. A lot can be argued into a security hole and because of that I don't think we're going to find a perfect formulation here for that.
