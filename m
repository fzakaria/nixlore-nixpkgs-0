From: "xqtc161" <xqtc161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: reload instead of restart when .netdev files change (systemd >= 257)
Date: Wed, 02 Dec 2026 10:30:58 +0000
Message-ID: <574094.c7342582817@nixpkgs.nixlore.dev>
In-Reply-To: <574094@nixpkgs.nixlore.dev>
References: <574094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574094#issuecomment-7342582817
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I just now saw this issue. I already opened a PR on Monday addressing the reload capability of networkd under https://github.com/NixOS/nixpkgs/pull/595739. Feel free to leave feedback and/or a review. If I had seen this issue earlier I would have waited, but to me it felt like a no-brainer. I also stumbled upon the problem with immutable settings of links and opened https://github.com/NixOS/nixpkgs/issues/595781. I can close the issue if discussion regarding immutable settings is to remain here.
