From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Mon, 05 Oct 2026 11:50:35 +0000
Message-ID: <570322.c5993845207@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-5993845207
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If so many of these packages support lua5.5 without any further changes

The summaries here are entirely AI generated (as I noted at the top). I don’t think it’s a good idea to merge a treewide update without some human testing and confirmation.

Edit: the other reason is that I’m changing `pkgs.lua` into an alias, not just changing the assignment. So I can’t just “make `pkgs.lua` 5.5 and see what breaks” because nixpkgs derivations can’t depend on aliases.
