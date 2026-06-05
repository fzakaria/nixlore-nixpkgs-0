From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: reenable Hydra build
Date: Fri, 05 Jun 2026 00:52:29 +0000
Message-ID: <528135.c4627204361@nixpkgs.nixlore.dev>
In-Reply-To: <528135@nixpkgs.nixlore.dev>
References: <528135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528135#issuecomment-4627204361
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I remember now. I actually added this because I saw it in other wrappers. Seems like the decision for packages like neovim is to build the unwrapped version but not the wrapper since it doesn't really benefit from caching.
