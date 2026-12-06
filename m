From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] t3code: 0.1.8 -> 0.1.14
Date: Sun, 06 Dec 2026 15:48:42 +0000
Message-ID: <598204.c7460177342@nixpkgs.nixlore.dev>
In-Reply-To: <598204@nixpkgs.nixlore.dev>
References: <598204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598204#issuecomment-7460177342
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate the intent to get these fixes merged, I’ve updated #589125 to 0.1.14, so I’m closing this PR and continuing the review there.

Superseding a PR can make sense when it’s abandoned or when a follow-up has fixes that unblock it. A different approach can also make sense as an alternative proposal. Here, #589125 is active and has been tracking releases, so combining it with several other PRs adds review work without unblocking the bump.

I agree each merge should leave the package working. #582297 is an existing browser issue, and the downloaded browser still needs `nix-ld` or manual patching on NixOS with this PR. The bump can land on its own, and the browser, passthru, and working-directory changes can be reviewed in their respective PRs.

PS. Some of the added commit bodies read like LLM-generated. for future PRs, see [nixpkgs prose guidance](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose)
