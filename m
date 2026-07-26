From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 16:36:21 +0000
Message-ID: <545925.c5084389835@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5084389835
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `NTL_TLS_HACK=off` doesn't cause problems on x86_64-linux. I've asked Shoup whether this is a good idea: https://github.com/libntl/ntl/issues/36.
