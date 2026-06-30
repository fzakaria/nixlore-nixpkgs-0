From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Tue, 30 Jun 2026 13:14:45 +0000
Message-ID: <534657.rc3498987545@nixpkgs.nixlore.dev>
In-Reply-To: <534657.rc3494540897@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev> <534657.rc3494540897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#discussion_r3498987545
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CLAUDE.md b/CLAUDE.md
> @@ -0,0 +1 @@
> +AGENTS.md

I don't think we should include this symlink, but instead add `CLAUDE.md` to `.gitignore` so it's trivial for Claude users to symlink themselves. Looking in that file we also exclude vscode, jetbrains, and helix files, and this feels equivalent to me when it comes to a specific/singular tool.

The bug for this is on Anthropic's side. We shouldn't create a file with their branding just because they refuse to support a de-facto standard.
