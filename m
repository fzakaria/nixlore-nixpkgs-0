From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] generateShellCompletions: init hook
Date: Fri, 23 Oct 2026 20:46:28 +0000
Message-ID: <576489.rc4364086756@nixpkgs.nixlore.dev>
In-Reply-To: <576489.patch.ad4845ec4d7e@nixpkgs.nixlore.dev>
References: <576489@nixpkgs.nixlore.dev> <576489.patch.ad4845ec4d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576489#discussion_r4364086756
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/generateShellCompletions.section.md b/doc/hooks/generateShellCompletions.section.md
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta.mainProgram = "foobar";
> +}
> +```
> +
> +:::
> +
> +Programs that use the dynamic completions of clap read `COMPLETE`.

Perhaps "clap's dynamic completions"?
