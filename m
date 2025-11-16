From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.2.1 -> 8.3.1
Date: Sun, 16 Nov 2025 13:12:51 +0000
Message-ID: <454434.r3470185815@nixpkgs.nixlore.dev>
In-Reply-To: <454434@nixpkgs.nixlore.dev>
References: <454434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454434#pullrequestreview-3470185815
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that click and all `passthru.tests` of click now build for both Python 3.12 and 3.13, including flask, but excluding mitmproxy which fails due to an unsatisfied version constraint on the brotli Python package (i.e., unrelated).

Reviewed-by: thunze <thunze@users.noreply.github.com>
