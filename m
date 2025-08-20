From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.openusd: 25.05.01 -> 25.08"
Date: Wed, 20 Aug 2025 11:41:38 +0000
Message-ID: <435178.c3205867176@nixpkgs.nixlore.dev>
In-Reply-To: <435178@nixpkgs.nixlore.dev>
References: <435178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435178#issuecomment-3205867176
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this is the ideal fix. Notably, 25.08 added python 3.13 support which we might want.
The patches fail, but embree 4 support was merged upstream on their development branch and will be coming to 25.11.

I am open to the proposed revert here, but i'd prefer a real fix (e.g. an update to an unstable version on the dev branch which includes the embree 4 support)
