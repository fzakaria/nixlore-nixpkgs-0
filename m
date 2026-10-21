From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uv-build: 0.12.5 -> 0.13.4
Date: Wed, 21 Oct 2026 21:47:46 +0000
Message-ID: <576993.c6327286349@nixpkgs.nixlore.dev>
In-Reply-To: <576993@nixpkgs.nixlore.dev>
References: <576993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576993#issuecomment-6327286349
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might still want to go ahead with the change and deal with the fallout because of [astral-sh/uv#22760](https://github.com/astral-sh/uv/pull/22760).

Thanks, I hate it.

> Do you think upstream would be receptive to have a feature that doesn't vendor certs? Not a blocker or anything, just an observation.

Honestly, a good week to pose that question. Ideally we could make whoever validates the certificates in this case honor our system ca bundle. Is that rustls or does webpki have validation logic?
