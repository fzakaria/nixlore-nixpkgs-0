From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use nix through nativeBuildInputs
Date: Mon, 07 Sep 2026 20:13:46 +0000
Message-ID: <561007.r5135032371@nixpkgs.nixlore.dev>
In-Reply-To: <561007@nixpkgs.nixlore.dev>
References: <561007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561007#pullrequestreview-5135032371
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Allows us to use dockerTools to build the nix docker image without overlays, which is good. Tested that I get the same store path now.
Further reasoning for using consistent nix: you wouldn't want the newly created image to need a potential store migration at startup.

Reviewed-by: xokdvium <xokdvium@users.noreply.github.com>
