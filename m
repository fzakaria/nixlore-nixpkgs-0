From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: remove from xorg namespace
Date: Sat, 10 Jan 2026 19:53:31 +0000
Message-ID: <478700.c3733438295@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700#issuecomment-3733438295
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

almost all xorg packages have already been moved to the top-level
the xorg namespace is just a bunch of aliases to the top level
this is the pr moving the last 6 packages to `pkgs/by-name` https://github.com/NixOS/nixpkgs/pull/478783
