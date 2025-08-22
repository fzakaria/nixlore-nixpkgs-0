From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] postgresqlPackages.pgvecto-rs: fix build with rust 1.89
Date: Fri, 22 Aug 2025 18:37:50 +0000
Message-ID: <435945.c3215272306@nixpkgs.nixlore.dev>
In-Reply-To: <435945@nixpkgs.nixlore.dev>
References: <435945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435945#issuecomment-3215272306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the same time, verification whether pgvecto.rs is actually abandoned / archived or not would be interesting. They *do* say:

> We have a new implementation [VectorChord](https://github.com/tensorchord/VectorChord/) with better stability and performance.

So maybe they really intend not to do anything about it anymore. In this case they should maybe archive the repo...
