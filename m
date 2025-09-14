From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add clarifying explanation about reference documentation
Date: Sun, 14 Sep 2025 09:55:46 +0000
Message-ID: <442442.rc2347228916@nixpkgs.nixlore.dev>
In-Reply-To: <442442.rc2345182214@nixpkgs.nixlore.dev>
References: <442442@nixpkgs.nixlore.dev> <442442.rc2345182214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442442#discussion_r2347228916
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -213,6 +213,23 @@ Put each sentence in its own line.
>  This makes reviews and suggestions much easier, since GitHub's review system is based on lines.
>  It also helps identifying long sentences at a glance.
>  
> +### Writing Reference Documentation
> +
> +[Reference documentation](https://diataxis.fr/reference/) should **only describe** the subject being documented.
> +
> +For that, use **descriptive, present-active** style. Avoid giving instructions, using imperative mood or adding opinions.

I just rephrased and added more details.

A docs guide for migration instructions is still missing, but i don't want to add it to this PR right now.
