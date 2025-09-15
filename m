From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 14:14:58 +0000
Message-ID: <442910.c3292393349@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3292393349
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about moving the derivation to pkgs/by-name/ne/nextcloudXX, build one version from source and just use an override for the other versions?

I'm pretty sure that this won't save asset rebuilds? Especially because it's not guaranteed that the sources are the same?

Also, how would moving _a single major version_ to by-name help with this? This really seems like _another_ attempt to move stuff to by-name just for the sake of it (some packages don't fit into that structure and that's fine).

> Instead of building all the Nextcloud apps from source here too, what about putting them into nextcloudApps subpackages first and include the default set into services.nextcloud.extraApps

Can you give a rationale for doing that, please?

This seems like needlessly overcomplicating stuff.
