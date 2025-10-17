From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: close empty PRs
Date: Fri, 17 Oct 2025 22:54:31 +0000
Message-ID: <453060.rc2441412940@nixpkgs.nixlore.dev>
In-Reply-To: <453060.patch.402b41c1257f@nixpkgs.nixlore.dev>
References: <453060@nixpkgs.nixlore.dev> <453060.patch.402b41c1257f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453060#discussion_r2441412940
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -20,6 +20,46 @@ module.exports = async ({ github, context, core, dry }) => {
>        })
>      ).data
>  
> +    // When the same change has already been merged to the target branch, a PR will still be
> +    // open and display the same changes - but the will not actually have an effect. This

```suggestion
    // open and display the same changes - but there will not actually be an effect. This
```
```suggestion
    // open and display the same changes - but will not actually have any effect. This
```
