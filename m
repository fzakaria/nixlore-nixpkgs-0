From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stac-validator: fix pyproject name
Date: Wed, 11 Nov 2026 12:20:33 +0000
Message-ID: <547349.c6795642154@nixpkgs.nixlore.dev>
In-Reply-To: <547349@nixpkgs.nixlore.dev>
References: <547349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547349#issuecomment-6795642154
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Readme announces they renamed stac-validator to stac-valid on pypi. I think we should match this change (and eventually add a "stac-validator" alias for backward compatibilities), because otherwise depending packages would break.
