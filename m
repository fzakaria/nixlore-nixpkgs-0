From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: add option to use hyperscan or vectorscan
Date: Tue, 16 Sep 2025 09:55:45 +0000
Message-ID: <443372.c3297272612@nixpkgs.nixlore.dev>
In-Reply-To: <443372@nixpkgs.nixlore.dev>
References: <443372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443372#issuecomment-3297272612
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok for the upgrades, I'll make sure of it in the future.

Yes, that opposite switch is what broke me. For some reason, vectorscan doesn't work on my hardware while hyperscan does.
Unless the hyperscan package is going away, we can offer the choice.
If it is going away, we should offer the option to build rspamd with neither vectorscan nor hyperscan, for compatibility with more hardware.
