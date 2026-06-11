From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootspec: honor boot.kernel.enable
Date: Thu, 11 Jun 2026 14:21:18 +0000
Message-ID: <530717.c4681563361@nixpkgs.nixlore.dev>
In-Reply-To: <530717@nixpkgs.nixlore.dev>
References: <530717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530717#issuecomment-4681563361
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't require a kernel anymore to generate a bootspec file, then I think we can just drop the container conditional as well and create boot.json in containers too, just without any kernel-related fields. The conditional is clearly already too tightly scoped anyway.

I don't think there's a real downside, besides the fact that the generated bootspec is technically not conforming to the actual spec, but we seem to be ok with that.
