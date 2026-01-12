From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: remove /nix/store paths in macro file
Date: Mon, 12 Jan 2026 17:10:57 +0000
Message-ID: <478948.c3739595058@nixpkgs.nixlore.dev>
In-Reply-To: <478948@nixpkgs.nixlore.dev>
References: <478948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478948#issuecomment-3739595058
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are legitimate use of GCC in RPM, when you build them.

I guess we could make some build parameter/flavor of rpm to limit those extra nodes in the graph, but this commit is clearly not the correct solution.
