From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkkc: drop
Date: Mon, 20 Oct 2025 01:47:37 +0000
Message-ID: <437721.c3420234089@nixpkgs.nixlore.dev>
In-Reply-To: <437721@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721#issuecomment-3420234089
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixpkgs-vet is failing because `pkgs/by-name/li/{libkkc,libkkc-data}` are still present.
