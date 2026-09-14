From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Mon, 14 Sep 2026 15:10:21 +0000
Message-ID: <562912.rc4006602823@nixpkgs.nixlore.dev>
In-Reply-To: <562912@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4006602823
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/docs-styleguide.js b/ci/github-script/docs-styleguide.js
> @@ -0,0 +1,102 @@
> [...]
> +        "- **Show, don't tell**: lead with a minimal working example; explanation follows the code.",
> +        '- **No meta-commentary**: don\'t write "This section explains how to…", just do it.',
> +        '- **Imperative mood and active voice**: "Run the command", not "The user should run the following command".',
> +        '- **Present tense**: "This creates a folder", not "This will create a folder".',
> +        '- **Be confident**: no hedging with "should", "might", "typically", "usually".',
> +        '- **Cut filler words**: "simply", "just", "easily", "basically"; "to", not "in order to".',
> +        '',
> +        'For larger changes, like adding or removing whole sections, ask the NixOS documentation team for a review.',

A separate markdown file for this string literal might be nice
