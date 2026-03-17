From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.00
Date: Tue, 17 Mar 2026 00:36:18 +0000
Message-ID: <500548.c4071539438@nixpkgs.nixlore.dev>
In-Reply-To: <500548@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548#issuecomment-4071539438
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize now that copying `fuse-overlayfs` is not the best way to go about this. I'm having troubles getting this set up with `wrapProgram` adding it to the path. Will update this PR when I get that working.
