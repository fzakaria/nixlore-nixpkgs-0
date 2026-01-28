From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.34.0 -> 1.34.1
Date: Wed, 28 Jan 2026 15:36:45 +0000
Message-ID: <484375.c3812012506@nixpkgs.nixlore.dev>
In-Reply-To: <484375@nixpkgs.nixlore.dev>
References: <484375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484375#issuecomment-3812012506
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged even though `meilisearch.tests` was failing:

```
machine # [    9.665338] meilisearch[845]: Error: TOML parse error at line 1, column 1
machine # [    9.667434] meilisearch[845]:   |
machine # [    9.669089] meilisearch[845]: 1 | db_path = "/var/lib/meilisearch"
machine # [    9.670721] meilisearch[845]:   | ^
machine # [    9.671784] meilisearch[845]: missing field `experimental_allowed_ip_networks`
```

This has been fixed in https://github.com/meilisearch/meilisearch/releases/tag/v1.34.2.
I'll open a PR shortly so we don't have to wait for @r-ryantm.
