From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 66 -> 67
Date: Mon, 10 Nov 2025 14:37:38 +0000
Message-ID: <460346.c3512084742@nixpkgs.nixlore.dev>
In-Reply-To: <460346@nixpkgs.nixlore.dev>
References: <460346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460346#issuecomment-3512084742
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm certain `passthru.updateScript` has nothing to do with it.

https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq

> r-ryantm gets its new version information from three sources:
> - Repology - information from Repology is delayed because it only updates when there is an unstable channel release
> - GitHub releases
> - **package passthru.updateScript**

So while it is able to infer updates through Repology and GitHub releases, this doesn't appear to be the case here, as no automated PR was created for this package. Saying `passthru.updateScript` has no effect on it definitely goes against what is documented though.
