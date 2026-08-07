From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] norgolith: 0.4.0 -> 1.3.1, norgolith-mcp: init at 1.1.0, norgolith-plugin-sdk: init at 1.1.1
Date: Fri, 07 Aug 2026 21:00:40 +0000
Message-ID: <543045.c5221951691@nixpkgs.nixlore.dev>
In-Reply-To: <543045@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045#issuecomment-5221951691
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of https://github.com/NixOS/nixpkgs/pull/539298 I now need to merge to master I think, I will rebase from newer nixpkgs later when nixpkgs has latest `libgit2`, because right now, latest 1.3 tag version of norgolith cannot be build using nixpkgs, as nixpkgs has older libgit2 crate https://github.com/norgolith/core/commit/57b79b96a0349e0c92ec7a1f59902fdb385b95f3

I think they should have pinged the mantainers of each package so they could say if the package is broken, or awaiting for pull request merge. But that's behind us now
