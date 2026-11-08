From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sun, 08 Nov 2026 11:33:50 +0000
Message-ID: <581542.rc4506053101@nixpkgs.nixlore.dev>
In-Reply-To: <581542.patch.ef5fe2b16f5b@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.patch.ef5fe2b16f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4506053101
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -945,14 +950,22 @@ The following situations are fully or partially exempt:
>  * Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.
>    However, if these tools had a significant technical influence on your contribution, you are still responsible for it per the Accountability section, and are expected to disclose this where relevant.
>  
> -* Use of machine translation is exempt from the requirement to understand the translated output.
> +* Use of machine translation is exempt from the requirement to understand the translated output, and from the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose).

We had a long discussion about this in the Nix team already, which is why I'm strongly suggesting just adopting our language verbatim. We do not want to accept localization patches that are LLM generated, but the way this is worded would allow that.
