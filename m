From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.2.14 -> 6.0.0, switch to Qt6
Date: Thu, 05 Feb 2026 23:28:27 +0000
Message-ID: <487214.c3856967545@nixpkgs.nixlore.dev>
In-Reply-To: <487214@nixpkgs.nixlore.dev>
References: <487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487214#issuecomment-3856967545
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

krita qt6 is still buggy, and python plugins need migration so for many people it makes sense to stay with qt5. Upstream's plan is to release both qt5 and experimental qt6 variant simultaneously during this transition. Krita's next release, krita 5.3.0 (qt5 variant) and 6.0.0 (qt6 variant), will in fact be built from the same commit. I think we should try to do the same in nixpkgs, provide qt5 variant by default and an option for qt6

I prepared to do so with
* https://github.com/NixOS/nixpkgs/pull/471324
* https://github.com/NixOS/nixpkgs/pull/471326 (missing qt6 version of krita-gmic and kseexpr)

Do you think it's a good idea to follow upstream plan and maintain both krita5 and krita6 until upstream drop qt5? Feel free to integrate the changes from my other PR into this one

Unrelated, but we also have another krita 5.2.15 PR pending https://github.com/NixOS/nixpkgs/pull/484754
