From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Tue, 17 Nov 2026 00:45:07 +0000
Message-ID: <581542.rc4593748977@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4501918233@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4501918233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4593748977
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -945,14 +950,22 @@ The following situations are fully or partially exempt:
> [...]
>  * Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
>    This does not waive any other requirement.
>  
>  * Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
>  
> +* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
> +  Disclosure of this is not required.
> +  Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.

I also agree with 7c6f434c here: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4508783462
