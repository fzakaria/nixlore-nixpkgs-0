From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spot: fix cross compilation
Date: Thu, 28 Aug 2025 21:32:48 +0000
Message-ID: <437722.r3166606250@nixpkgs.nixlore.dev>
In-Reply-To: <437722@nixpkgs.nixlore.dev>
References: <437722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437722#pullrequestreview-3166606250
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

```console
> nix build -f . pkgsCross.aarch64-multiplatform.spot --print-out-paths
/nix/store/g9xbv33frij9fm2827sx81bdsw6zbd9n-spot-aarch64-unknown-linux-gnu-0.5.0
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
