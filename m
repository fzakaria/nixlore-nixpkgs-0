From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Wed, 11 Feb 2026 02:38:10 +0000
Message-ID: <489139.c3881792041@nixpkgs.nixlore.dev>
In-Reply-To: <489139@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#issuecomment-3881792041
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried reworking the `meta.platforms` logic to allow for additional constraints per package in addition to filtering by the system double used to key into the set of packages defined.
