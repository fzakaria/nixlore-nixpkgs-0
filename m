From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: document write permissions
Date: Wed, 04 Mar 2026 10:43:18 +0000
Message-ID: <496418.rc2883072561@nixpkgs.nixlore.dev>
In-Reply-To: <496418.patch.55b21e9fd6f1@nixpkgs.nixlore.dev>
References: <496418@nixpkgs.nixlore.dev> <496418.patch.55b21e9fd6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496418#discussion_r2883072561
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -65,8 +65,7 @@ jobs:
>      needs: [prepare]
>      uses: ./.github/workflows/check.yml
>      permissions:
> -      # cherry-picks; formality right now, but unused
> -      pull-requests: write
> +      pull-requests: write # cherry-picks; formality right now, but unused

Slightly off-topic/out-of-scope: we could align the wording with the `eval` job's comments:

```suggestion
      pull-requests: write # cherry-picks: unused in merge queue but required for check workflow
```

?
