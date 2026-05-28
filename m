From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 07:20:09 +0000
Message-ID: <524984.c4561656713@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561656713
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think it is very unlikely that anyone would want to add these as a separate flake. Plus, I don't think its a good idea (updating the flake input is annoying, plus it sets a weird precedent for future projects)

Plus hydra would probably built it if it was exposed in the package set. So we'd be adding additional complexity and layers of indirection for literally 0 benefit

I think we should either add them all here, or selectively add them. I think a separate repo that we put into nixpkgs is not the solution.

Of course, if perchun wants to put these in the NUR, I think that's a great idea.
