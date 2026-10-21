From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpupad: 3.4.1 -> 4.7.0
Date: Wed, 21 Oct 2026 22:08:49 +0000
Message-ID: <555353.c6327633805@nixpkgs.nixlore.dev>
In-Reply-To: <555353@nixpkgs.nixlore.dev>
References: <555353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555353#issuecomment-6327633805
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've squashed your commits in.  Yes, I'd like them packaged so they can be updated on their own, the same way gpupad already takes directx-headers, kissfft, spirv-cross and vulkan-memory-allocator from Nixpkgs.  Building against their latest releases instead of gpupad's pinned revisions also means that if something breaks, we notice and fix it right away.
