From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sun, 26 Jul 2026 14:39:53 +0000
Message-ID: <545516.c5083953035@nixpkgs.nixlore.dev>
In-Reply-To: <545516@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#issuecomment-5083953035
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out, I didn't notice that `plenary-nvim` is included in `telescope-nvim`'s `requiredLuaModules`, so I'll look into handling transitive `requiredLuaModules` after this.

I have linked to the correct issue for `run-nvim`, and added documentation for transitive deps and `checkInputs`.
