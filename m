From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql18Packages: fix build or mark as broken
Date: Sun, 03 Aug 2025 16:45:57 +0000
Message-ID: <429371.c3148545183@nixpkgs.nixlore.dev>
In-Reply-To: <429371@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371#issuecomment-3148545183
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My argument for marking this one as broken is that it explicitly does not support pg18 unless it is updated in the future. Doesn't matter if pg18 is upgraded to a stable version.

Just thought it would help with reducing the load on hydra, but feel free to close.
