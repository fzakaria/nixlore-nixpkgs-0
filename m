From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: depends on insecure libsoup_2_4
Date: Tue, 29 Jul 2025 15:33:32 +0000
Message-ID: <429268.c3133056481@nixpkgs.nixlore.dev>
In-Reply-To: <429268@nixpkgs.nixlore.dev>
References: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3133056481
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian has already addressed this by backporting the upstream libsoup3 migration (PR [#99](https://github.com/nzjrs/osm-gps-map/pull/99)) into their package.

See:

    Debian bug report: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1073952

    Patch diff: https://salsa.debian.org/debian/osm-gps-map/-/blob/master/debian/patches/libsoup3.patch

    Package version including fix: osm-gps-map (1.2.0-3)

It would be great if we could apply this patch.
