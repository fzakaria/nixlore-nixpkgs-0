From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Wed, 22 Oct 2025 07:22:39 +0000
Message-ID: <450190.c3430811771@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3430811771
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All looks promising so far, there are a lot of (undocumented) gotchas. We probably need help backporting it to stable and documenting usage, even someone to write a wiki page.

You might be waiting quite a while with `--cores 1`, it'll take about an hour with 16 cores and 128GB RAM.
