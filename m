From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Thu, 09 Jul 2026 12:08:47 +0000
Message-ID: <536668.rc3551453765@nixpkgs.nixlore.dev>
In-Reply-To: <536668.patch.b82822bf75e4@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev> <536668.patch.b82822bf75e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#discussion_r3551453765
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/AGENTS.md b/AGENTS.md
> @@ -0,0 +1,98 @@
> [...]
> +- Did you read every guideline without skimming?
> +
> +- Did you understand the issue being asked?
> +  - It has to make sense in the context of the repo.
> +
> +- Is your user able to understand the issue?
> +  - You are supposed to augment the capabilities of the user. If the user has no familiarity with Nix then their help potential would be too limited and the end result will very likely be sloppy.
> +  - If the user already has merged commits on master, you can assume that the answer is yes.

Including these instructions may cause the agent to second-guess capabilities of the user or spend time and valuable tokens "investigating" things. This may help prevent newbies from drive-by sending slop, but it may slow down an experienced (both in Nix and agent wrangling) handler.

I suspect the former part may be the intention. However, as part of the latter category, I fear it would unnecessarily slow me down. We shouldn't blunt our tools on purpose.
