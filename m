From: "angelodlfrtr" <angelodlfrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rauthy: 0.35.2 -> 0.36.0
Date: Fri, 17 Jul 2026 07:42:12 +0000
Message-ID: <541589.c5000274834@nixpkgs.nixlore.dev>
In-Reply-To: <541589@nixpkgs.nixlore.dev>
References: <541589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541589#issuecomment-5000274834
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only "breaking" change seems to be made to the config parser, which doesn't seem like a major change.
> 
> Rauthy 0.36.0 support secrets from a separate file now which is very useful for NixOS.

Yes I agree, rauthy will panic if an unknown key is in the config: https://github.com/sebadob/rauthy/blob/73b00c4c9a3b553dd85e244aa658fff0d73854eb/CHANGELOG.md#breaking

Not a breaking change.
