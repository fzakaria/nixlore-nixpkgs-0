From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-fonts: split into individual font packages
Date: Sat, 18 Jul 2026 01:09:17 +0000
Message-ID: <511127.c5009079740@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127#issuecomment-5009079740
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'd probably lose searchability on search.nixos.org

Using multiple outputs is probably not the right way to go.

What I have seen is that the package set `authentik-outposts` appears in search using `recurseIntoAttrs` in `top-level` while the package set is defined in `by-name` as part of `authentik`.

I would think that we should be able to do something similar here with the `google-fonts` or `fontPackages` variables.
