From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storage3: fix typo
Date: Tue, 05 Aug 2025 05:46:43 +0000
Message-ID: <430804.c3153389001@nixpkgs.nixlore.dev>
In-Reply-To: <430804@nixpkgs.nixlore.dev>
References: <430804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430804#issuecomment-3153389001
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Btw I believe the commit format should be `python313Packages.storage3: fix typo` for CI to pick it up properly
> 
> Yea, agreed changing the commit name. Think it's fine with python3packages though.

https://github.com/NixOS/nixpkgs/blob/97f10072a48ab66d368537d9904a736046f65dce/doc/languages-frameworks/python.section.md?plain=1#L2127-L2130

We don't use ofborg anymore afaik but `python3Packages` is an alias not an actual attribute in `pkgs`.
