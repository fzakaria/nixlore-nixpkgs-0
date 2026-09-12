From: "Limosine" <Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 17:18:30 +0000
Message-ID: <562613.c5647455925@nixpkgs.nixlore.dev>
In-Reply-To: <562613@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#issuecomment-5647455925
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `cargoTestFlags = [ "--lib" "--bins" ];`? It is used in cqlsh-rs's derivation for example.
