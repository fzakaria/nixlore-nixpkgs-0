From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 15:35:59 +0000
Message-ID: <570530.c5997744118@nixpkgs.nixlore.dev>
In-Reply-To: <570530@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530#issuecomment-5997744118
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually... I forgot about the `5.5` alias change, too... if we keep `lua` around, this might not be needed if we just bump the default `lua` alias to point at 5.5

Aliases aren’t allowed to be used in nixpkgs derivations. So you do need to choose a lua version.
