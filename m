From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Fri, 23 Oct 2026 13:13:49 +0000
Message-ID: <575988.c6365715455@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6365715455
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did find that contrary to the support matrix on their website, pro 26.1.1 does not actually support Cyclone 10GX devices, which are the only devices that can be used on pro license-free. I might roll the version back to 26.1.0 so that there is more device support by default (Looks like only the 2x.x.0 versions have 10GX?)
