From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] miniflux: 2.2.15 -> 2.2.16
Date: Thu, 08 Jan 2026 01:47:23 +0000
Message-ID: <477817.r3637394569@nixpkgs.nixlore.dev>
In-Reply-To: <477817@nixpkgs.nixlore.dev>
References: <477817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477817#pullrequestreview-3637394569
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/NixOS/nixpkgs/pull/477679#discussion_r2670590228 applies here too, but let's not defer merging this security backport any further.

```shellSession
$ nix-build -A miniflux.tests
/nix/store/s8hlrjb1ir8l5gfng8mimcjf9hm2k6p0-vm-test-run-miniflux
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
