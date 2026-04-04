From: "Toboi" <Toboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Firefox Crashes when Opening Links in Element
Date: Sat, 04 Apr 2026 11:33:12 +0000
Message-ID: <498954.c4186979131@nixpkgs.nixlore.dev>
In-Reply-To: <498954@nixpkgs.nixlore.dev>
References: <498954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498954#issuecomment-4186979131
X-GitHub-Login: Toboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to set `xdg.portal.xdgOpenUsePortal = true` in home-manager to get it to work. I think there's also a nixos variant: https://search.nixos.org/options?channel=unstable&query=xdg.portal&show=xdg.portal.xdgOpenUsePortal
