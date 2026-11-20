From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Fri, 20 Nov 2026 02:49:29 +0000
Message-ID: <589629.c7028770254@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7028770254
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also your suggestion to set the envvar is likely correct. Normally the ninja phase prints nothing so making the warning go away should fix the problem.

Debugging the same issue different project: https://github.com/huggingface/trl/issues/8136

Intro pr for the warning: https://github.com/triton-lang/triton/pull/12479
