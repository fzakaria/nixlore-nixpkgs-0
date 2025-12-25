From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Thu, 25 Dec 2025 21:38:15 +0000
Message-ID: <432788.c3691762171@nixpkgs.nixlore.dev>
In-Reply-To: <432788@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#issuecomment-3691762171
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says there is a tiny eval regression around `pkgsLLVM.git-doc`. Attempted to fix it as:
- https://github.com/NixOS/nixpkgs/pull/474199
