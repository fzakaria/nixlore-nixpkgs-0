From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 04 Jul 2026 14:04:38 +0000
Message-ID: <498040.c4882326051@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4882326051
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this building for you? Am I supposed to do something unusual to get this working?

It should build, yes

If nixpkgs-review fails - then either CPU builds are broken (I'm only testing with rocm enabled in nixpkgs config), or it breaks because nixpkgs-review tries to merge this branch somewhere

I'll rebase this branch to the current staging-next later today
