From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Mon, 02 Nov 2026 10:57:46 +0000
Message-ID: <581542.rc4441543321@nixpkgs.nixlore.dev>
In-Reply-To: <581542.rc4441522997@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.rc4441522997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4441543321
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -945,14 +950,22 @@ The following situations are fully or partially exempt:
> [...]
>  
> +* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
> +  Disclosure of this is not required.
> +  Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.
> +
> +* Contributors may trigger LLM-based automated reviews on their own draft PRs.
> +  Before marking their PR ready for review, they must summarise, in their own words, all issues raised by automated reviews that they judge to be still outstanding.
> +  If possible, they must also mark as resolved or hide issues that they consider resolved, irrelevant, or otherwise not worth addressing.

perhaps 
```suggestion
* Contributors may trigger LLM-based automated reviews on their own draft PRs.
  Before marking their PR ready for review, they must summarise, in their own words, all issues raised by automated reviews that they judge to be still outstanding.
  If possible, they must also mark as resolved or hide issues that they consider resolved, irrelevant (e.g. out of scope or stylistic) or otherwise not worth addressing.
```
