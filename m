From: "zeidlos" <zeidlos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdmr: 0.14.1 -> 0.15.1
Date: Fri, 24 Jul 2026 19:02:22 +0000
Message-ID: <543000.c5073479779@nixpkgs.nixlore.dev>
In-Reply-To: <543000@nixpkgs.nixlore.dev>
References: <543000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543000#issuecomment-5073479779
X-GitHub-Login: zeidlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the issue with the Darwin build.
qdmr 0.15.0 introduced a dependency on kdePackages.qtmultimedia which has some issues still pending https://github.com/NixOS/nixpkgs/pull/490318 and https://github.com/NixOS/nixpkgs/pull/492649 for Darwin.

What would be the best course of action?
