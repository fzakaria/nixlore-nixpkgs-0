From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: convert more to TypeScript
Date: Mon, 28 Sep 2026 08:43:15 +0000
Message-ID: <567584.rc4120157405@nixpkgs.nixlore.dev>
In-Reply-To: <567584.patch.00954dbca63b@nixpkgs.nixlore.dev>
References: <567584@nixpkgs.nixlore.dev> <567584.patch.00954dbca63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567584#discussion_r4120157405
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/withRateLimit.ts b/ci/github-script/withRateLimit.ts
> @@ -1,8 +1,25 @@
> [...]
> +export default async (
> +  {
> +    github,
> +    core,
> +    maxConcurrent = 1,
> +  }: {
> +    github: InstanceType<typeof import('@actions/github/lib/utils').GitHub>
> +    core: typeof import('@actions/core')

Same
