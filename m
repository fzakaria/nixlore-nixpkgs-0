From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 14:58:25 +0000
Message-ID: <444821.c3369113393@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3369113393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ND clause in particular conflicts with common practices like patching, wrapping, and even distributing compiled outputs, while the NC clause creates uncertainty for many users. Marking the package as unfree or disabling Hydra doesn’t really address those underlying issues imho.

Marking the package as unfree and not distributing it solves that. End users need to verify themselves if they comply with the license and we do not distribute anything falling under that license.

> Given these restrictions, is it legally safe for nixpkgs to reintroduce this package?

We have built instructions for software which require a bought commercial license which is way more restrictive. 

> Even if we don’t provide prebuilt binaries, Hydra and binary caches may end up distributing them, which could violate the ND clause.

How? hydra.nixos.org never builds unfree packages.

> And marking the package as unfree in metadata doesn’t resolve the underlying license restrictions.

They don't need to be solved. That is an exercise for the end user.
