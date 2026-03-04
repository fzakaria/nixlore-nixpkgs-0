From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: document write permissions
Date: Wed, 04 Mar 2026 10:47:48 +0000
Message-ID: <496418.rc2883092311@nixpkgs.nixlore.dev>
In-Reply-To: <496418.patch.55b21e9fd6f1@nixpkgs.nixlore.dev>
References: <496418@nixpkgs.nixlore.dev> <496418.patch.55b21e9fd6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496418#discussion_r2883092311
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
> @@ -21,8 +21,7 @@ jobs:
>    prepare:
>      runs-on: ubuntu-slim
>      permissions:
> -      # wrong branch review comment
> -      pull-requests: write
> +      pull-requests: write # posting wrong branch review comments

```suggestion
      pull-requests: write # submitting 'wrong branch' reviews
```
