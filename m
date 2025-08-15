From: "guillaumematheron" <guillaumematheron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flightgear: use forked openscenegraph
Date: Fri, 15 Aug 2025 23:45:13 +0000
Message-ID: <432102.c3193010647@nixpkgs.nixlore.dev>
In-Reply-To: <432102@nixpkgs.nixlore.dev>
References: <432102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432102#issuecomment-3193010647
X-GitHub-Login: guillaumematheron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I extracted the openscenegraph fork into its own nix file, not exposed.
For simgear, I suggest leaving it as is (in pkgs/by-name/si/simgear) to avoid removing a working package from the namespace.
