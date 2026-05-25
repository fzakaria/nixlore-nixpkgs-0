From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plover: reference to `python3Packages.plover_5` instead of `python3Packages.plover_4`
Date: Mon, 25 May 2026 11:35:48 +0000
Message-ID: <517601.c4533935368@nixpkgs.nixlore.dev>
In-Reply-To: <517601@nixpkgs.nixlore.dev>
References: <517601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517601#issuecomment-4533935368
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 What do you think about pointing `python3Packages.plover` to `python3Packages.plover_5`?

I'm worried that `python3Packages.plover_4` couldn't make it through the Nixpkgs 26.05 lifecycle and would be crippled by setuptools's `pkg_resources` deprecation.
