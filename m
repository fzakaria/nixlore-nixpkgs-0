From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Fri, 21 Nov 2025 02:56:07 +0000
Message-ID: <444337.r3490994109@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#pullrequestreview-3490994109
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per your nixpkgs-review and the Ofborg results, this breaks Darwin. It builds without this PR on Hydra (https://hydra.nixos.org/build/313318701 and https://hydra.nixos.org/build/313318699), so we should not merge this without a fix.
