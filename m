From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: remove usage of `with`
Date: Tue, 28 Jul 2026 21:09:11 +0000
Message-ID: <546793.c5109701997@nixpkgs.nixlore.dev>
In-Reply-To: <546793@nixpkgs.nixlore.dev>
References: <546793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546793#issuecomment-5109701997
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is so much churn on these configuration files that adding these functions to the inherit list and removing them when not used anymore (temporarily!) is something I'd really like to avoid.

Fair. This was a 10-minute patch since @hsjobeki has mentioned `with` being a performance footgun. But I'm fine to drop it.
