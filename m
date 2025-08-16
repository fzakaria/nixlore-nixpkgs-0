From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Sat, 16 Aug 2025 20:07:18 +0000
Message-ID: <433681.c3193882094@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3193882094
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about alternative ways to implement this, postInit or similar would work but I don't really see any other use case for postInit. I agree it would be cleaner to expose git configuration (not sure but this might also enable actually using SSH by configuring a private key so a private repo can be fetched, which might be useful outside nixpkgs) and if that sounds good to you I'll implement it
