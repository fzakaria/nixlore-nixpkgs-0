From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: 580.159.03 -> 580.159.04
Date: Fri, 22 May 2026 19:07:43 +0000
Message-ID: <520219.c4521988942@nixpkgs.nixlore.dev>
In-Reply-To: <520219@nixpkgs.nixlore.dev>
References: <520219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520219#issuecomment-4521988942
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Persistenced version got pushed 4 days ago, updated hash.
- Fixed `fabricmanager` hash. Turns out this uses `fetchurl` instead of `fetchzip` so I was calculating the wrong hash.
