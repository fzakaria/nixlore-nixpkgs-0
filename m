From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.109.1 -> 1.6.0
Date: Thu, 17 Sep 2026 21:53:31 +0000
Message-ID: <564043.c5721739661@nixpkgs.nixlore.dev>
In-Reply-To: <564043@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043#issuecomment-5721739661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage re: the build failure on Darwin, it looks like you need to disable the sandbox there.

Would `__darwinAllowLocalNetworking = true;` help?
