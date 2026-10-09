From: "emily-lavender" <emily-lavender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Fri, 09 Oct 2026 09:41:27 +0000
Message-ID: <572037.c6078401147@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#issuecomment-6078401147
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the CI failures are due to warnings from the alias, I'll try adding `dontDistribute`
