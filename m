From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sun, 08 Nov 2026 11:58:50 +0000
Message-ID: <581542.rc4506126664@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4506047356@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4506047356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4506126664
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -945,14 +950,22 @@ The following situations are fully or partially exempt:
> [...]
>  * Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
>  
> +* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
> +  Disclosure of this is not required.
> +  Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.
> +
> +* Contributors may trigger LLM-based automated reviews on their own draft PRs.
> +  Before marking their PR ready for review, they must summarise, in their own words, all issues raised by automated reviews that they judge to be still outstanding.

Because it is not _their own_ clanker, the tokens are paid by GitHub and the result as posted as a review, and the rules regulate GitHub reviews.
