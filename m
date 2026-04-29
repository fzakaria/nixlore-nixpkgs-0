From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 20:25:42 +0000
Message-ID: <514587.rc3163952242@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3163952242
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +
> +* Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, and the Nixpkgs security tracker bot.
> +
> +* Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.
> +  However, if these tools had a significant technical influence on your contribution, you are still responsible for it per the Accountability section, and are expected to disclose this where relevant.
> +
> +* Use of machine translation is exempt from the requirement to understand the translated output.
> +  However, the requirements of appropriate confidence in the original text, responsibility, and disclosure still apply, and you are encouraged to additionally include the original untranslated contribution.

I believe this isn't even an "exemption" as such, more of a clarification of how we interpret what machine translation does. Rather than reasoning about "interactiveness" we could talk how direct or how "invertible" the correspondence between the inputs and the outputs is.

```suggestion
* Machine translation is assumed to be sufficiently interactive for the contributor to retain their understanding and confidence in the generated outputs.
  The accountability and disclosure policies still apply, and you are encouraged to include the original untranslated contribution.
```
