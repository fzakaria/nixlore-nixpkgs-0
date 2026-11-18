From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: 7.44.0 -> 7.46.0
Date: Wed, 18 Nov 2026 17:57:26 +0000
Message-ID: <589140.c6986975395@nixpkgs.nixlore.dev>
In-Reply-To: <589140@nixpkgs.nixlore.dev>
References: <589140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589140#issuecomment-6986975395
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was making a PR to replace `cmakeFlagsArray` -> `cmakeFlags` (since `__structuredAttrs` are enabled we don't need `...Array`) - maybe that could be included here as well?

Also, when comparing the outputs for that change I noticed that the package (at 7.44) is not reproducible: a build date is embedded in `$out/man/mann/tkhtml.n` - I tried to fix it but it's a rather complicated package, could you perhaps take a look at that?
