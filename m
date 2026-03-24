From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.py-netgear-plus: init at 0.4.7
Date: Tue, 24 Mar 2026 09:32:09 +0000
Message-ID: <500755.r3997638122@nixpkgs.nixlore.dev>
In-Reply-To: <500755@nixpkgs.nixlore.dev>
References: <500755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500755#pullrequestreview-3997638122
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

finalAttrs is not available for python packages in 25.11.

Find a corrected version using `rec` in #502980
