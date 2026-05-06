From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: add patches
Date: Wed, 06 May 2026 23:40:25 +0000
Message-ID: <517316.c4392993594@nixpkgs.nixlore.dev>
In-Reply-To: <517316@nixpkgs.nixlore.dev>
References: <517316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517316#issuecomment-4392993594
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trying to build xdg-utils and python3Packages.python-magic now.

`python-magic` likely won't build because of its tests; see #517359 for a fix
