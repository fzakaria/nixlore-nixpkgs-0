From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Thu, 27 Nov 2025 12:26:58 +0000
Message-ID: <464170.rc2568429594@nixpkgs.nixlore.dev>
In-Reply-To: <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2568429594
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -294,12 +308,32 @@ async function handleMerge({
>        )
>        body.push(
>          '> [!TIP]',
> -        '> Maintainers eligible to merge are:',
> +        '> Maintainers eligible to merge with the merge bot are:',

```suggestion
        '> Maintainers eligible to merge using the merge bot are:',
```
