From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootspec: honor boot.kernel.enable
Date: Thu, 11 Jun 2026 15:05:52 +0000
Message-ID: <530717.c4681991850@nixpkgs.nixlore.dev>
In-Reply-To: <530717@nixpkgs.nixlore.dev>
References: <530717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530717#issuecomment-4681991850
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't know what the use-case for that could be, but making it conditional on the kernel only at least matches the bootspec spec.

I'm still considering whether we should just drop the condition altogether though.
