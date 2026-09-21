From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matter-server: migrate to compatibility layer for matterjs-server
Date: Mon, 21 Sep 2026 13:40:26 +0000
Message-ID: <565383.r5267299219@nixpkgs.nixlore.dev>
In-Reply-To: <565383@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383#pullrequestreview-5267299219
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not happy about this, I don't think NixOS is ready for doing state migrations. I'd rather you just deprecate and remove matter-server and tell people to use `services.matterjs-server`.
