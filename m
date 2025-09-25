From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(podman): add mandatory runtime dependencies
Date: Thu, 25 Sep 2025 13:01:15 +0000
Message-ID: <444116.c3333849829@nixpkgs.nixlore.dev>
In-Reply-To: <444116@nixpkgs.nixlore.dev>
References: <444116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444116#issuecomment-3333849829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, I didn't realize these had previously been deliberately dropped. Are you asking for a revert?


no, we forced a rebuild with that and having iptables or nftables uncessarily is not that bad, they are pretty small.

>  It there a way we can clearly communicate when a package is not intended for direct use, without using its corresponding NixOS module

Basically any more complex software that has a module is supposed to be consumed through its module.

The main downside of this is, that we ship uncessary dependencies which are not big in this case, so it is fine.
