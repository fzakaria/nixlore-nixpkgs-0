From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.3.1 -> 6.5.0
Date: Wed, 17 Dec 2025 00:22:45 +0000
Message-ID: <469685.c3663018304@nixpkgs.nixlore.dev>
In-Reply-To: <469685@nixpkgs.nixlore.dev>
References: <469685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469685#issuecomment-3663018304
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> compressai and ax-platform both fail on `master`.

@mdaniels5757 https://github.com/NixOS/nixpkgs/pull/471495 fixes ax-platform (was a problem with prerequisite `pymoo`).

compressai is a different matter: a failing test in prerequisite torch-geometric
