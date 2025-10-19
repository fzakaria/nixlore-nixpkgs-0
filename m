From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: 9.8 -> 9.9
Date: Sun, 19 Oct 2025 11:15:20 +0000
Message-ID: <453177.c3419583483@nixpkgs.nixlore.dev>
In-Reply-To: <453177@nixpkgs.nixlore.dev>
References: <453177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453177#issuecomment-3419583483
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on darwin is caused by https://github.com/NixOS/nixpkgs/issues/415328. If I build the cache first with 
```nix build .\#pgadmin4.offlineCache --option sandbox relaxed``` and then pgadmin with ```nix build .\#pgadmin4 --option sandbox true``` it succeeds.
