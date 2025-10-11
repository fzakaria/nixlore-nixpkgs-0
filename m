From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:00:21 +0000
Message-ID: <451168.rc2423200104@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.eea09eb9d320@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.eea09eb9d320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423200104
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/comment.yml b/.github/workflows/comment.yml
> @@ -0,0 +1,49 @@
> [...]
> +                  addReaction(input: {
> +                    content: EYES,
> +                    subjectId: $node_id
> +                  })
> +                  { clientMutationId }
> +                }`,
> +                { node_id },
> +              )

Any abuse risk here? Rate limits?
