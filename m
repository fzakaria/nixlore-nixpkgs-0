From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rift-wm: 0.6.7 -> 0.8.5
Date: Sun, 01 Nov 2026 14:43:15 +0000
Message-ID: <576297.c6559457635@nixpkgs.nixlore.dev>
In-Reply-To: <576297@nixpkgs.nixlore.dev>
References: <576297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576297#issuecomment-6559457635
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eveeifyeve Could you pls update this to `0.7.2` before merging? Thanks.

Also FYI, for `0.7.2` you may need to skip another test:
```
actor::reactor::tests::named_pin_reload_moves_immediately_without_growing_catalog
```
For me, this builds: https://github.com/cybardev/nix-channel/blob/dcbe47cd/pkg/rift-wm/package.nix
