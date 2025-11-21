From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: inline patch files from dead sources
Date: Fri, 21 Nov 2025 21:44:28 +0000
Message-ID: <463819.c3564685151@nixpkgs.nixlore.dev>
In-Reply-To: <463819@nixpkgs.nixlore.dev>
References: <463819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463819#issuecomment-3564685151
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This needs to target `staging`, not `master` because of the mass rebuilds.
2. @RossSmyth not everyone can rely on `cache.nixos.org` so I don't think it's pointless.

Moreover, we normally use the internet archive to pin artifacts for which no stable URL exists and placing them directly in the nixpkgs repo would balloon the size of the repo (e.g. tarballs). I think it's weird to do it just to store a little patch when we have so many in-tree already.

Even from the perspective of the Internet Archive, it might be nice for us to reduce the load we cause them where possible :)
