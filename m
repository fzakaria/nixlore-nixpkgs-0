From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: 2.1.1 -> 2.2.0
Date: Thu, 18 Sep 2025 07:28:09 +0000
Message-ID: <443845.c3305814565@nixpkgs.nixlore.dev>
In-Reply-To: <443845@nixpkgs.nixlore.dev>
References: <443845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443845#issuecomment-3305814565
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osm2pgsql-expire` is built

```
[ 98%] Linking CXX executable osm2pgsql-expire
[ 98%] Built target osm2pgsql-expire
```

but it looks like it is not [installed](https://github.com/osm2pgsql-dev/osm2pgsql/blob/master/CMakeLists.txt#L331-L337). I am not sure if this is intentional or it is a mistake. But this is not the issue on our side.
