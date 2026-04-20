From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] firefly-iii-data-importer: 2.0.4 -> 2.2.2
Date: Mon, 20 Apr 2026 10:51:27 +0000
Message-ID: <507270.c4280007346@nixpkgs.nixlore.dev>
In-Reply-To: <507270@nixpkgs.nixlore.dev>
References: <507270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507270#issuecomment-4280007346
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 I wouldn't say that's a breaking change. The only problem I can see come up is if someone is overriding the `php84` input, but I'd argue that is not a "supported API".

There are no other packages depending on this one afaik, and there are no breaking changes application-wise, so the underlying PHP version shouldn't matter IMO.
And I just re-checked the release notes, there is also a brief mention of security issues being fixed, so I'd say it's better to backport: https://github.com/firefly-iii/data-importer/releases/tag/v2.2.0

I understand if you prefer not to backport this tho.
