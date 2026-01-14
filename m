From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Wed, 14 Jan 2026 10:18:23 +0000
Message-ID: <443520.c3748812652@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3748812652
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, i was using the version from before the deepin switch. It seems the deepin version just works. I did try the deepin version before too, but the last attempt with that failed because the power-on in the DT was subtly broken without the patches at https://lore.kernel.org/linux-rockchip/20251109141859.206835-1-naoki@radxa.com/, i needed to do that *and* the deepin driver fork. Seems to work now.

I do not feel confident commenting on the code quality / maintenance / license situation, but it does at least seem to work at a first glance now!
