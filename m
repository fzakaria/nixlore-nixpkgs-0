From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hickle: fix building
Date: Sat, 18 Jul 2026 15:29:05 +0000
Message-ID: <539689.c5011817727@nixpkgs.nixlore.dev>
In-Reply-To: <539689@nixpkgs.nixlore.dev>
References: <539689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539689#issuecomment-5011817727
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All this `substituteInPlace` is quite brittle, can you instead create a patch? preferable also submit it upstream
