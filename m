From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Wed, 25 Mar 2026 11:44:29 +0000
Message-ID: <453273.c4125935273@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-4125935273
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I guess we could adapt the architecture introduced by https://github.com/NixOS/nixpkgs/pull/364167 .
This would mean that the [openssl-fipsinstall program](https://docs.openssl.org/master/man1/openssl-fipsinstall/) has it's own package and the FIPS provider is added to the openssl.cnf via the new method introduced in the PR.
Let me know, what y'all think about that @andrewzah
