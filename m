From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:00:44 +0000
Message-ID: <451168.rc2423200220@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.d78de156279d@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.d78de156279d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423200220
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
> @@ -88,10 +88,10 @@ jobs:
>        systems: ${{ needs.prepare.outputs.systems }}
>        testVersions: ${{ contains(fromJSON(needs.prepare.outputs.touched), 'pinned') && !contains(fromJSON(needs.prepare.outputs.headBranch).type, 'development') }}
>  
> -  labels:
> -    name: Labels
> +  bot:
> +    name: Bot

(My name quibble applies to all the instances.)
