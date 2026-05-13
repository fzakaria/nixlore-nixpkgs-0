From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Wed, 13 May 2026 14:55:08 +0000
Message-ID: <519733.c4442305670@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#issuecomment-4442305670
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I were to symlink, what method should I add the command with?

I'd assume a simple `ln -sf` type link. 

> Should I use a phase? what kind of hook?

probably `postInstall`
