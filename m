From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 13:50:39 +0000
Message-ID: <498040.c5179996617@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5179996617
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, how hard would it be to jump to 0.26.0 @CertainLach?

I have no idea, I think we should first merge 0.24.0, because it might need more version bumps across the stack, especially given that we may encounter breakages on all 3 backends (cuda, rocm, and now we have cpu break...)
