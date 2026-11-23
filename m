From: "trevorm4" <trevorm4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: Force awakened-poe-trade to use electron_43
Date: Mon, 23 Nov 2026 07:25:24 +0000
Message-ID: <591917.c7094311747@nixpkgs.nixlore.dev>
In-Reply-To: <591917@nixpkgs.nixlore.dev>
References: <591917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591917#issuecomment-7094311747
X-GitHub-Login: trevorm4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea ideally the upstream would support the most recent version of electron, but moving it off of electron_43 would make it non-functional. I myself ran into this when trying to build it locally with an updated flake that was using electron 45.
