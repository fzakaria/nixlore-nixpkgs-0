From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Thu, 01 Oct 2026 07:29:09 +0000
Message-ID: <564893.c5926809591@nixpkgs.nixlore.dev>
In-Reply-To: <564893@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#issuecomment-5926809591
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link --print-out-paths -f . qq; echo "EXIT CODE: $?"
/nix/store/dk6ysif3dq4b286bvkhrmqxk5d4j0yka-qq-3.2.34-2026-09-24
EXIT CODE: 0
```

@ryan4yin It should be able to build now (though theoretically I should have built it before as well. Is there a difference between `nix build` and `nixpkgs-review`? My device's performance seems insufficient to support a full `nixpkgs-review`.)

Oh, perhaps it was affected by the `nix-prefech-url` caching before. This time I deleted the cache in the store and rebuilt it, and there shouldn't be any problems now (h...hopefully).
