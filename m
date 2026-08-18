From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Tue, 18 Aug 2026 05:12:46 +0000
Message-ID: <453273.c5323908499@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-5323908499
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee Looking at this PR again, it seems better to keep the fips logic in a separate public flake.

We could keep `enableFIPS`, but it'd add a lot of logic and testing for something that *very* few people would use, outside of a specific government context. I guess it depends on how big of a scope the security-review team has in mind for openssl.
