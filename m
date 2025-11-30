From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Sun, 30 Nov 2025 20:20:29 +0000
Message-ID: <438433.c3593287310@nixpkgs.nixlore.dev>
In-Reply-To: <438433@nixpkgs.nixlore.dev>
References: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433#issuecomment-3593287310
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ du -h --apparent-size /nix/store/hdj4wkgqifh1cg99z7g87n5180lp12iw-envoy-1.36.2-deps.tar.gz
6.1G    /nix/store/hdj4wkgqifh1cg99z7g87n5180lp12iw-envoy-1.36.2-deps.tar.gz
```

sigh. i'm not sure what to do here...maybe jump through extra hops to compress the deps via maximum level zstd/xz? going back to using system go could fix it until the next go bump break everything again, so somebody would need to watch for go bumps and update the hashes. do you have any ideas? @lukegb
