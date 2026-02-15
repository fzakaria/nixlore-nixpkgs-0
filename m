From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Sun, 15 Feb 2026 18:02:59 +0000
Message-ID: <488333.c3904922228@nixpkgs.nixlore.dev>
In-Reply-To: <488333@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#issuecomment-3904922228
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ❌ 2 packages failed to build:
> > 
> > * markitdown-mcp
> > * markitdown-mcp.dist
> 
> Looks like I need to exclude this platform. Can I read the logs somewhere? Maybe I can resolve it or tell upstream

Yes you can read them here : https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22037867904/job/63673730782
Yes I think you can just exclude x86_64-darwin
