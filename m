From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: warn about merge commits in pull requests
Date: Sat, 14 Nov 2026 03:23:15 +0000
Message-ID: <585847.rc4571200935@nixpkgs.nixlore.dev>
In-Reply-To: <585847.patch.6a04aab4a9e5@nixpkgs.nixlore.dev>
References: <585847@nixpkgs.nixlore.dev> <585847.patch.6a04aab4a9e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585847#discussion_r4571200935
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.ts b/ci/github-script/lint-commits.ts
> @@ -64,6 +65,22 @@ interface CheckCommitMessagesProps {
>    core: Core
>  }
>  
> +async function checkMergeCommits({ commits, core }: CheckCommitMessagesProps) {

strictly speaking there's nothing async here, but I matched the rest.
