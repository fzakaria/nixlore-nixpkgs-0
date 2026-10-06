From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lsfg-vk-2.0.0
Date: Tue, 06 Oct 2026 11:57:26 +0000
Message-ID: <570824.c6015725706@nixpkgs.nixlore.dev>
In-Reply-To: <570824@nixpkgs.nixlore.dev>
References: <570824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570824#issuecomment-6015725706
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure this is an home-manager thing. Can you try setting `home-manager.useGlobalPkgs = true;` or `nixpkgs.config.allowUnfree = true;` but in your home-manager config?

Yes, this was the issue - setting `nixpkgs.config.allowUnfree = true;` in home-manager fixing it. Strange, but I had some unfree programs declared in hm without issues.
