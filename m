From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robot-descriptions: 1.20.0 -> 1.21.0
Date: Wed, 10 Sep 2025 08:00:21 +0000
Message-ID: <441603.r3204942768@nixpkgs.nixlore.dev>
In-Reply-To: <441603@nixpkgs.nixlore.dev>
References: <441603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441603#pullrequestreview-3204942768
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff lgtm, upstream changelog seems fine, and viser examples are still working with
```
nix build .#python312Packages.viser.src
nix-shell -I nixpkgs=. \
     -p "python312.withPackages (p: [ p.viser ] ++ p.viser.optional-dependencies.examples)" \
     --command "python result/examples/04_demos/02_urdf_visualizer.py"

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
