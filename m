From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: compute LUA_PATH/LUA_CPATH used in makeWrapper with Nix directly
Date: Thu, 17 Sep 2026 14:41:15 +0000
Message-ID: <564206.c5716258673@nixpkgs.nixlore.dev>
In-Reply-To: <564206@nixpkgs.nixlore.dev>
References: <564206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564206#issuecomment-5716258673
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Can we bypass the makeWrapper warning somehow ?

Not at the moment but I suppose we could also just make an allowlist to skip LUA_PATH at the wrapper warning level if it's the best way to handle it right now. What do you think?

I'm not particularly happy about the change in the PR, the existing setup is not really easy to follow with the variables set by an imported script :)
