From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 19:51:02 +0000
Message-ID: <589077.rc4590700188@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588521897@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588521897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4590700188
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

Notably, I'm not even saying that the team has sole authority. Just that the individual members of that team, being the ones that are responsible for doing what the team does, are likely to have good technical knowledge, including the kind of changes that are likely to be beneficial and/or cause maintenance problems. To that end, their opinions should be considered more heavily than the opinions of those unrelated to the maintenance effort.

I interpret authority here not to mean "I say this, therefore this must happen" power but more of a soft "we should either defer to their expertise or a understand why they are coming at it with the perspective they have before rejecting their opinion" sort of soft authority. Ideally that sort of treatment would be applied to everyone, but let's be honest, nobody has that kind of bandwidth. Requiring that sort of treatment for those specific groups of people however is _not_ unreasonable since they're the ones that most have to deal with the fallout of the resolution.
