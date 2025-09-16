From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Tue, 16 Sep 2025 08:36:34 +0000
Message-ID: <442910.c3296620927@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3296620927
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, how would moving _a single major version_ to by-name help with this? This really seems like _another_ attempt to move stuff to by-name just for the sake of it (some packages don't fit into that structure and that's fine).

Maybe only have the newest Nextcloud version in `pkgs/by-name` such as any other web app like InvoicePlane, WordPress or DokuWiki and then just overwrite the version tag and hash in `pkgs/top-level`

> > Instead of building all the Nextcloud apps from source here too, what about putting them into nextcloudApps subpackages first and include the default set into services.nextcloud.extraApps
> 
> Can you give a rationale for doing that, please?
> This seems like needlessly overcomplicating stuff.

In my opinion the Nextcloud derivation in this PR is too big and complex for now. As a NixOS newbie I wouldn't knew where to start. So building just Nextcloud core/server and pulling all default required apps from pkgs.nextcloudApps would be a simpler and more straightforward approach
