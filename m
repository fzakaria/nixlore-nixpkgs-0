From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-modules: use clr.localGpuTargets everywhere
Date: Sun, 25 Jan 2026 10:42:43 +0000
Message-ID: <482549.c3796418266@nixpkgs.nixlore.dev>
In-Reply-To: <482549@nixpkgs.nixlore.dev>
References: <482549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482549#issuecomment-3796418266
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova I've tested with what I have (gfx1100 and gfx1151). Needed exception for `composable_kernel` because it's marked broken if gfx9 isn't in the targets. But otherwise seems to work.
