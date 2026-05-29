From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash_extender: add Darwin to badPlatforms
Date: Fri, 29 May 2026 01:06:20 +0000
Message-ID: <521438.r4385836720@nixpkgs.nixlore.dev>
In-Reply-To: <521438@nixpkgs.nixlore.dev>
References: <521438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521438#pullrequestreview-4385836720
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can't backport this, because it's succeeding on Linux: https://hydra.nixos.org/build/329785652.

Probably I'd drop on master and mark broken for darwin on stable?
