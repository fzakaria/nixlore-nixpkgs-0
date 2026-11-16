From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "CONTRIBUTING: ban most LLM prose""
Date: Mon, 16 Nov 2026 02:00:42 +0000
Message-ID: <588642.rc4581324609@nixpkgs.nixlore.dev>
In-Reply-To: <588642.patch.f5ebbffb413e@nixpkgs.nixlore.dev>
References: <588642@nixpkgs.nixlore.dev> <588642.patch.f5ebbffb413e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588642#discussion_r4581324609
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -963,14 +968,22 @@ The following situations are fully or partially exempt:
>  * Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.

```suggestion
* Use of AI tools for research, testing, debugging, copy editing, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.
```

Addresses https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-6897878948. (I think it's already covered by "private review", but better to be clear on this.)
