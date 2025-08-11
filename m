From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Mon, 11 Aug 2025 07:39:35 +0000
Message-ID: <432089.c3173596453@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#issuecomment-3173596453
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #429473 is merged and `osm-gps-map` doesn't use `libsoup_2_4`, this pr removes the insecure flag on `ansel`.

CI failures seem to be unrelated to this pr.
