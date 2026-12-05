From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo: init at 0.5.11
Date: Sat, 05 Dec 2026 22:38:08 +0000
Message-ID: <589916.c7446938388@nixpkgs.nixlore.dev>
In-Reply-To: <589916@nixpkgs.nixlore.dev>
References: <589916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589916#issuecomment-7446938388
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing!

Since 0.5.9 only the version and hashes changed, so the MCP difference should come from upstream. [0.5.10](https://github.com/ProtonLumo/lumo-desktop/blob/8009991dd07446206fbd65e101406c4b9d1a22b7/changelog.md#0510) switched custom MCP server args from comma-separated to one per line. Maybe that broke your config? If your server takes several args, try re-entering them. If it still breaks with this PR's package, it's worth an upstream issue.
  
Afaik nixpkgs wants new packages at the latest  version when they're merged, and as a single init commit, which is why I've been force-pushing.
