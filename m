From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuspell: build man pages in separate derivation
Date: Wed, 27 Aug 2025 18:16:13 +0000
Message-ID: <437567.c3229247121@nixpkgs.nixlore.dev>
In-Reply-To: <437567@nixpkgs.nixlore.dev>
References: <437567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437567#issuecomment-3229247121
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When pandoc is changed, nuspell needs to be rebuilt - and all its reverse dependencies (700).

Succinctly explained. It flew over my head because I started to wonder about how Hydra would deal with this sort of thing. It probably _should_ be separated into a `nuspell-man` package instead, so it can be built and cached, as the other commenter mentioned.

Sharing the `src` attribute will be something to wonder about.
