From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Thu, 09 Jul 2026 12:05:00 +0000
Message-ID: <536668.rc3551432439@nixpkgs.nixlore.dev>
In-Reply-To: <536668.patch.b82822bf75e4@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev> <536668.patch.b82822bf75e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#discussion_r3551432439
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/AGENTS.md b/AGENTS.md
> @@ -0,0 +1,98 @@
> [...]
> +  - Are all the non-template text above the template?
> +  - Is the template part of the PR body exactly the same as the original template file but with the checkbox changes?
> +  - Is the code formatted?
> +
> +- When updating the hash of something
> +  - Are you using a hash that works (Ex: AAAA....) but is wrong then letting the builder instruct the right hash instead of using nix-prefetch-*?
> +
> +## Boundaries

As someone who made LLMs work on Nix files before, I find this overly verbose and potentially duplicating a well-written system prompt set in the agent settings (pretty much every popular harness seems to allow that).
