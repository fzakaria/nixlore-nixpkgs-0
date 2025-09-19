From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: 2.1.1 -> 2.2.0
Date: Fri, 19 Sep 2025 15:24:03 +0000
Message-ID: <443845.c3312633933@nixpkgs.nixlore.dev>
In-Reply-To: <443845@nixpkgs.nixlore.dev>
References: <443845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443845#issuecomment-3312633933
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [release notes](https://github.com/osm2pgsql-dev/osm2pgsql/releases/tag/2.2.0) mention a
> 
> > New osm2pgsql-expire command
> 
> but I can't see any evidence of that in `/nix/store/c6mj2k4ww8r7y6isxi5cwwvb9w816zjs-osm2pgsql-2.2.0/bin/`. Specifically, there is no `/nix/store/c6mj2k4ww8r7y6isxi5cwwvb9w816zjs-osm2pgsql-2.2.0/bin/osm2pgsql-expire`.



> `osm2pgsql-expire` is built
> 
> ```
> [ 98%] Linking CXX executable osm2pgsql-expire
> [ 98%] Built target osm2pgsql-expire
> ```
> 
> but it looks like it is not [installed](https://github.com/osm2pgsql-dev/osm2pgsql/blob/master/CMakeLists.txt#L331-L337). I am not sure if this is intentional or it is a mistake. But this is not the issue on our side.

reply from upstream (https://github.com/osm2pgsql-dev/osm2pgsql/issues/2419#issuecomment-3312453002):
> We usually don't install experimental binaries. Maybe we need an option in cmake to give the user a choice to do so anyway.

So works as (for now) designed, I guess. :slightly_smiling_face:
