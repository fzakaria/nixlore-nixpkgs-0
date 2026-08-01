From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sat, 01 Aug 2026 19:10:47 +0000
Message-ID: <547964.c5152975399@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5152975399
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit behind on maintaining Lua projects (e.g. both Luacheck and LDoc are in urgent need of releases) and hope to get around to it in the next month — I have ~3 weeks blocked out for a Lua project that will itself need those deps refreshed.

I've known for a while that LDoc needed to port to a fresher Markdown parser. If anybody wants to contribute to that we'd be happy to drop the (optional) markdown dependency. If Nix *needs* to it wouldn't be the end of the world to drop the optional dependency now, although there are quite a few projects in the wild that use it.
