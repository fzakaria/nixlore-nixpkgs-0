From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport release-25.05] python3Packages.django_5: 5.1 -> 5.2
Date: Sat, 30 Aug 2025 23:19:17 +0000
Message-ID: <432476.c3239600428@nixpkgs.nixlore.dev>
In-Reply-To: <432476@nixpkgs.nixlore.dev>
References: <432476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432476#issuecomment-3239600428
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is missing b3ad82595583b1a4d1f7536551bf8338ba2ae513 among others (see https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/python-modules/django/5_1.nix). You might also want to backport some of the changes in https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/python-modules/django, if they are missing in https://github.com/NixOS/nixpkgs/commits/release-25.05/pkgs/development/python-modules/django.
