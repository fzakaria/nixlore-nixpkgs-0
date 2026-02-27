From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg: skip failing test
Date: Fri, 27 Feb 2026 00:32:51 +0000
Message-ID: <494510.c3970044179@nixpkgs.nixlore.dev>
In-Reply-To: <494510@nixpkgs.nixlore.dev>
References: <494510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494510#issuecomment-3970044179
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some bisecting and the issue comes from https://github.com/qwj/python-proxy/compare/2.7.2...2.7.3

IMO, this is just a test issue (upstream [tests with pproxy 2.7.0](https://github.com/psycopg/psycopg/blob/db3c43584320ab5d97e49378e5c9dc09a560b031/tests/constraints.txt#L14)).
