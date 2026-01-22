From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-modules: use clr.localGpuTargets everywhere
Date: Thu, 22 Jan 2026 11:57:40 +0000
Message-ID: <482549.c3784008956@nixpkgs.nixlore.dev>
In-Reply-To: <482549@nixpkgs.nixlore.dev>
References: <482549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482549#issuecomment-3784008956
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

composable_kernel fails to build on gfx11, which is not fixed until 7.2.0:

https://github.com/ROCm/composable_kernel/commit/f22740df827e65f04f0a5100ba9c1416faf73852

(got 7.2.0 to work with _a lot_ of hacks lol.)
