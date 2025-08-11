From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 1.99.1 -> 1.99.9
Date: Mon, 11 Aug 2025 19:33:59 +0000
Message-ID: <432888.c3176601566@nixpkgs.nixlore.dev>
In-Reply-To: <432888@nixpkgs.nixlore.dev>
References: <432888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432888#issuecomment-3176601566
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this update `ChatCompletionMessageToolCall` was changed to `ChatCompletionMessageToolCallUnion` and `ChatCompletionTool` to `ChatCompletionToolUnion`. That's basically what is causing all the build failures of dependent packages, usually in the import check or test phases of the builds.

@happysalada not sure how we should proceed here. Should be wait until the most important dependents get an update to resolve this before merging?
