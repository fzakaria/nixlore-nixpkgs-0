From: "emily-lavender" <emily-lavender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Fri, 09 Oct 2026 09:01:09 +0000
Message-ID: <572037.c6077799600@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#issuecomment-6077799600
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it, while the previous `luaPackages.fennel` did propagate `lua`, `fennel` shouldn't; the whole point is that users of `fennel` should be able to use their own lua version. I have moved lua from propagatedBuildInputs to buildInputs.
