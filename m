From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Sat, 07 Nov 2026 17:01:48 +0000
Message-ID: <583203.c6710336489@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6710336489
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently using IWD with Linux 7.2 and it is working, so something else is wrong with your config. I would focus on debugging Linux 7.2 since that is known to work (and predates the AF_ALG deprecation). If you suspect AF_ALG is broken on your setup, you could try running the test suites from https://github.com/montjoie/cryptotest.
