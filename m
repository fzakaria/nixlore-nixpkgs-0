From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: directory structure for package sets
Date: Thu, 22 Jan 2026 13:11:38 +0000
Message-ID: <482537.c3784345508@nixpkgs.nixlore.dev>
In-Reply-To: <482537@nixpkgs.nixlore.dev>
References: <482537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482537#issuecomment-3784345508
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks for the clarification.

So in the longrun this might be the desired route, but to improve the situation with `nushell` plugins lagging behind it might be worth to take the intermediate step to move them (alongside the `nushell` package itself) to `pkgs/by-name` right now.
