From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.31.0 -> 1.32.0
Date: Tue, 03 Nov 2026 15:43:42 +0000
Message-ID: <575451.r5755139756@nixpkgs.nixlore.dev>
In-Reply-To: <575451@nixpkgs.nixlore.dev>
References: <575451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575451#pullrequestreview-5755139756
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me. did some testing on x86_64-linux, where this fixes the build with llvm 23. also seems to correctly handle "hello-world" level examples (i don't have enough familiarity to do much deeper testing).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
