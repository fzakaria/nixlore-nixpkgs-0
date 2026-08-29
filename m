From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: remove unneeded CMAKE_BUILD_TYPE
Date: Sat, 29 Aug 2026 22:25:00 +0000
Message-ID: <442105.c5465232833@nixpkgs.nixlore.dev>
In-Reply-To: <442105@nixpkgs.nixlore.dev>
References: <442105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442105#issuecomment-5465232833
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this could be rebased onto master that would be great. I resolved the more trivial cases in https://github.com/NixOS/nixpkgs/pull/557230. apache-orc, which was the package causing the mass-rebuild, was handled separately in https://github.com/NixOS/nixpkgs/pull/557461.

I'd still encourage you to keep all of the other cleanup and modernizing you did; some of these packages sorely need it. The reviews on https://github.com/NixOS/nixpkgs/pull/557230 mention some other things that could be cleaned up if you're looking for ideas.

Happy to take a look at this once it's rebased :)
