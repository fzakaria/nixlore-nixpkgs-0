From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 15 Apr 2026 19:37:20 +0000
Message-ID: <498040.c4254918230@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4254918230
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also considering the other vllm bumping PR (https://github.com/NixOS/nixpkgs/pull/504975).

I don't think this PR is even relevant, considering that it doesn't even have the changes to make the updated version work on either cuda or rocm, and that this PR was already updated to 0.19.0

Cuda testing is needed, since I don't use it, and have only merged changes proposed by the others to make it work

As for merging - I think the biggest blocker is opentelemetry-api, since it requires staging
