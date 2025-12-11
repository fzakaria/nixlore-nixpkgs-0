From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nanobind: 2.9.2 -> 2.10.1
Date: Thu, 11 Dec 2025 16:55:55 +0000
Message-ID: <469291.r3568404065@nixpkgs.nixlore.dev>
In-Reply-To: <469291@nixpkgs.nixlore.dev>
References: <469291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469291#pullrequestreview-3568404065
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi @phiadaarr and thanks for the update and the heads-up :)

This is an issue caused by incompatible uses of https://cmake.org/cmake/help/latest/module/FindPython.html and https://cmake.org/cmake/help/latest/module/FindPython3.html

I've already reported similar issues to upstream, and it is now going through an important CMake refactor, so I guess for now your fix is good enough, and I'll remove the patch when upsteam will be in a better shape

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
