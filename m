From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sun, 08 Nov 2026 11:56:08 +0000
Message-ID: <581542.rc4506118942@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4506041680@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4506041680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4506118942
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -945,14 +950,22 @@ The following situations are fully or partially exempt:
> [...]
>    However, the requirements of appropriate confidence in the original text, responsibility, and disclosure still apply, and you are encouraged to additionally include the original untranslated contribution.
>  
>  * Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
>    This does not waive any other requirement.
>  
>  * Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
>  
> +* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.

First lines of Nix commit messages are prose, first lines of most Nixpkgs commit messages are code, by all of: rigid syntax, usability by further automated tooling, narrow scope of meaning conveyed (version bump or fix build or enable one more platform)
