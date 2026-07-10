From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecspresso: 2.8.4 -> 2.8.5
Date: Fri, 10 Jul 2026 20:28:03 +0000
Message-ID: <539310.c4939284801@nixpkgs.nixlore.dev>
In-Reply-To: <539310@nixpkgs.nixlore.dev>
References: <539310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539310#issuecomment-4939284801
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `ldflags` need an update.
> 
> what type of update would be needed for the ldflags? is it about -s and -w being somewhat redundant?

See https://github.com/kayac/ecspresso/compare/v2.8.4...v2.8.5#diff-42e26dc67aed8aa3edb2472b4403288c1699fb6dc47419b9a475f0f224fe4689

It's about version embedding.
