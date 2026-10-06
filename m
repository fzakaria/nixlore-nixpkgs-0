From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fennel-ls: use Lua 5.5
Date: Tue, 06 Oct 2026 09:41:37 +0000
Message-ID: <570705.c6013573551@nixpkgs.nixlore.dev>
In-Reply-To: <570705@nixpkgs.nixlore.dev>
References: <570705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570705#issuecomment-6013573551
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it is currently using vendored lua 5.5 because it couldn't find a lua 5.5 in environment ?
If that is the case then this is a no-brainer. Initially I had feared some users used fennel-ls with lua5.1 for neovim plugin development (in which case https://github.com/NixOS/nixpkgs/issues/506834 might be relevant).
