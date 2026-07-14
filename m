From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: remove sqliteSupport
Date: Tue, 14 Jul 2026 21:20:25 +0000
Message-ID: <541202.c4974102589@nixpkgs.nixlore.dev>
In-Reply-To: <541202@nixpkgs.nixlore.dev>
References: <541202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541202#issuecomment-4974102589
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding, this would break all plugins specifying `database: true` but not `database_type: asyncpg` in their `maubot.yaml`. I went through all the plugins listed on https://plugins.mau.bot/ and counted 13 such plugins.
