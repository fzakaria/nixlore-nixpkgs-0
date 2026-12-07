From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.5 -> 1.2.0
Date: Mon, 07 Dec 2026 05:05:20 +0000
Message-ID: <598548.c7472374111@nixpkgs.nixlore.dev>
In-Reply-To: <598548@nixpkgs.nixlore.dev>
References: <598548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598548#issuecomment-7472374111
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `TestExtractWithInvalidSeeds/extract_with_corrupted_blob1_seed_and_a_valid_seed` fails if reflinking is possible between test data and build directory.
