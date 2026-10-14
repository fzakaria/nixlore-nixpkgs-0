From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyterhub: 5.5.0 -> 6.0.1
Date: Wed, 14 Oct 2026 13:52:32 +0000
Message-ID: <573357.c6169973324@nixpkgs.nixlore.dev>
In-Reply-To: <573357@nixpkgs.nixlore.dev>
References: <573357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573357#issuecomment-6169973324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue that failed the test was fixed with [jupyterhub/oauthenticator#841](https://github.com/jupyterhub/oauthenticator/pull/841) but this is not part of the release.

Can't we just `fetchpatch` it then?
