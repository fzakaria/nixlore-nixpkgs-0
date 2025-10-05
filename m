From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.1.1 -> 4.1.2
Date: Sun, 05 Oct 2025 14:49:40 +0000
Message-ID: <446919.c3369109031@nixpkgs.nixlore.dev>
In-Reply-To: <446919@nixpkgs.nixlore.dev>
References: <446919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446919#issuecomment-3369109031
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/geospatial ready for review, but please note that after digging a bit, I decided to mark python-mapnik as broken: apparently [some patches need to be applied](https://github.com/mapnik/python-mapnik/issues/279#issuecomment-2525056436) and the build doesn't even work with them. There are PRs associated with each patch, some of them sitting there since 2023...

If it was only me, I'd remove this package from nixpkgs without blinking 😄 What do you think?
