From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix-moretea: update dependencies for yarn2nix
Date: Wed, 17 Dec 2025 16:35:48 +0000
Message-ID: <465389.r3588595802@nixpkgs.nixlore.dev>
In-Reply-To: <465389@nixpkgs.nixlore.dev>
References: <465389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465389#pullrequestreview-3588595802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good way we rebuild all the package that are effected by this change?

I am asking because it is calculated to only be one rebuild, due to FODs, but it would probably be a good idea to rebuild a few FODs to verify that they are equal. Maybe that needs to be done by hand?
