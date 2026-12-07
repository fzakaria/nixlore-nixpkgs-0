From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: take meta.mainProgram from the compiler, not the wrapper name
Date: Mon, 07 Dec 2026 08:17:12 +0000
Message-ID: <598641.c7476025264@nixpkgs.nixlore.dev>
In-Reply-To: <598641@nixpkgs.nixlore.dev>
References: <598641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598641#issuecomment-7476025264
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get some information about [why this change is needed](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages), or what it supports? Presumably the condition was put there for a reason in the past, if you want to remove it I'd hope to see some rationale. Otherwise someone might just add it straight back in, without fixing whatever you are trying to fix?

+1 — I had the same question while reviewing this. Having some context on why the original condition was added and what this change unblocks would be really helpful.
