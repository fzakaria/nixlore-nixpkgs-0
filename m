From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: document write permissions
Date: Wed, 04 Mar 2026 10:35:52 +0000
Message-ID: <496418.rc2883039781@nixpkgs.nixlore.dev>
In-Reply-To: <496418.patch.55b21e9fd6f1@nixpkgs.nixlore.dev>
References: <496418@nixpkgs.nixlore.dev> <496418.patch.55b21e9fd6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496418#discussion_r2883039781
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -248,8 +248,8 @@ jobs:
>      needs: [eval]
>      if: ${{ !cancelled() && !failure() }}
>      permissions:
> -      pull-requests: write
> -      statuses: write
> +      pull-requests: write # posting comparison results as PR comments
> +      statuses: write # creating commit statuses with eval summary

```suggestion
      statuses: write # creating 'Eval Summary' commit status
```
