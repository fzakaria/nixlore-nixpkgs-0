From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacov: fix HTML report generation
Date: Mon, 01 Dec 2025 21:55:05 +0000
Message-ID: <466150.c3599128637@nixpkgs.nixlore.dev>
In-Reply-To: <466150@nixpkgs.nixlore.dev>
References: <466150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466150#issuecomment-3599128637
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the explanation. Seems like iluacov is the only one using datafile and I suspect datafile (and its approach) is brittle so no point in fixing datafile probably. Feel free to keep the luacov override. Ok to merge as is but if you think you know to write a simple test, it could be useful.
