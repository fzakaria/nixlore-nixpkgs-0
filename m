From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Refactor/readme and stylesheet
Date: Sat, 17 Oct 2026 11:18:03 +0000
Message-ID: <572065.rc4302473286@nixpkgs.nixlore.dev>
In-Reply-To: <572065.patch.09051cb6900f@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev> <572065.patch.09051cb6900f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065#discussion_r4302473286
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/styleguide.md b/doc/styleguide.md
> @@ -316,6 +316,19 @@ Delete on sight:
> [...]
> +Put each sentence in its own line.
> +This is [semantic line break](https://sembr.org/).
> +It makes reviews and suggestions much easier, since GitHub's review system is based on lines.
> +
> +A single line break on source markdown renders output in the same line.
> +Two consecutive line breaks will render a line break in the output.
> +
> +Not everything has been migrated to this format yet.

Do not mention current state in the styleguide. It captures how content should be, this line becomes stale and adds nothing
