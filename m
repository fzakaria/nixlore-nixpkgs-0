From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlite-utils: 3.39 -> 4.0
Date: Sat, 11 Jul 2026 07:25:08 +0000
Message-ID: <540546.c4943537162@nixpkgs.nixlore.dev>
In-Reply-To: <540546@nixpkgs.nixlore.dev>
References: <540546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540546#issuecomment-4943537162
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like sqlite-migrate needs to update 0.2 and probably start to consider dropping it simonw/sqlite-migrate#18.

for that reason, it cannot update here. I will create another PR that does both in one go.
