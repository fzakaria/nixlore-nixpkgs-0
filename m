From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymeshlab: move to python modules
Date: Fri, 07 Nov 2025 08:34:58 +0000
Message-ID: <459346.c3501294930@nixpkgs.nixlore.dev>
In-Reply-To: <459346@nixpkgs.nixlore.dev>
References: <459346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459346#issuecomment-3501294930
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I double checked, the libsForQt5.callPackage does not seem necessary, so to fix this issue we can instead use a standard python callPackage: https://github.com/nim65s/nixpkgs/commit/629589955b7597a8648f570cfeb12a6ee95a8e7d
