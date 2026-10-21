From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] hath-rust: 1.17.0 -> 1.18.0
Date: Wed, 21 Oct 2026 12:53:59 +0000
Message-ID: <576812.c6316506938@nixpkgs.nixlore.dev>
In-Reply-To: <576812@nixpkgs.nixlore.dev>
References: <576812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576812#issuecomment-6316506938
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to use `rustPackages_1_97.rustPlatform.buildRustPackage` to meet the rustc version requirement.
