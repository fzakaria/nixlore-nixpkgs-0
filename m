From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.11.0 -> 26.12.0
Date: Fri, 04 Dec 2026 00:20:03 +0000
Message-ID: <597259.r6181049227@nixpkgs.nixlore.dev>
In-Reply-To: <597259@nixpkgs.nixlore.dev>
References: <597259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597259#pullrequestreview-6181049227
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test couldn't be built because

```
error: Cannot build '/nix/store/ba9rsgrwdpgk1xi7n347bv3majcamw38-container-test-run-actual.drv'.
       Reason: missing system features
       Required features: {nixos-test, uid-range}
       Available features: {benchmark, big-parallel, kvm, nixos-test}
```
And I don't want to enable an experimental feature that I know nothing about.

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
