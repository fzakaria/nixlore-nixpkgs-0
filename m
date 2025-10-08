From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Wed, 08 Oct 2025 11:35:41 +0000
Message-ID: <449587.c3381106009@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3381106009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should remove that default. We have no way of knowing what a good value there for end users is.

> The reality is that no sane user should bother with this, as evident by this value not having changed in over a decade. 

My nix-gc runs around that time and would never finish completely. Just one example to strength my point above.

> No one should care about a measly 4 minute increase, especially when it is intended to run when no one cares.
> I do not want to bloat my tree with such a trivial and negligible declaration.

This contradicts itself. Why do you then care about the 4 minute change if no one should care?
