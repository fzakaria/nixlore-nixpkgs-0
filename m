From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: update Lua versions of unmaintained packages
Date: Tue, 06 Oct 2026 18:20:23 +0000
Message-ID: <570680.c6022680660@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680#issuecomment-6022680660
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restricted this PR to just contain updates to Lua 5.5, and only packages that do not have a maintainer.

Also ran diffoscope on `alephone` -- the only differences are embedded store paths
