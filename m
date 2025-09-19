From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add clarifying explanation about reference documentation
Date: Fri, 19 Sep 2025 17:26:21 +0000
Message-ID: <442442.rc2363812325@nixpkgs.nixlore.dev>
In-Reply-To: <442442.patch.0862b930668f@nixpkgs.nixlore.dev>
References: <442442@nixpkgs.nixlore.dev> <442442.patch.0862b930668f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442442#discussion_r2363812325
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -213,6 +213,37 @@ Put each sentence in its own line.
> [...]
> +
> +We use **descriptive, present-active** style to describe.
> +
> +👉 Rule of thumb: Always describe what the function does. Only give instructions when the user actually needs to act (e.g. migrations).
> +
> +👉 When drafting, think of a full sentence like: *"subtractValues does ..."*
> +
> +But since the function name already appears in the signature or heading, repeating it is redundant. Drop the subject and start directly with the verb:

```suggestion
### Writing Function Documentation

Function documentation is *reference documentation*, for which
[diataxis Reference documentation](https://diataxis.fr/reference/) (8 minutes) is **mandatory reading**.

On top of the diataxis framework, which provides a balanced perspective on what reference documentation should contain, we apply a specific style rule to function documentation:
the first sentence is in present tense, active voice, and the subject is omitted, referring implicitly to the name of the function.
For example:
```
