From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Mon, 20 Apr 2026 08:00:34 +0000
Message-ID: <509749.c4278838835@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749#issuecomment-4278838835
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth , Does this encourage IFD in the module system? This PR doesn't introduce a new IFD vector in principle, but it does make it considerably easier to trip into it accidentally. Personally i have always used `imports = [ "${pins.hello}/module.nix" ]` syntax with the explicit string coercion
