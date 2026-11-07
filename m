From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [26.05] python3Packages.pypdf: 6.15.0 -> 6.21.4
Date: Sat, 07 Nov 2026 21:12:53 +0000
Message-ID: <582473.c6713083620@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473#issuecomment-6713083620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason to target staging-26.05 since tzdata is cached by Hydra. The failure was caused by sphinx.
