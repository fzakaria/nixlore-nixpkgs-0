From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokuwiki: fix caddy route rewrite for /_detail
Date: Wed, 07 Jan 2026 07:57:44 +0000
Message-ID: <477650.r3633737574@nixpkgs.nixlore.dev>
In-Reply-To: <477650@nixpkgs.nixlore.dev>
References: <477650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477650#pullrequestreview-3633737574
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
λ ~/nixpkgs/ bdcf325fe11d nix-build -A nixosTests.dokuwiki
/nix/store/khk656bfwx8hmb24147ndx1wsn1vq62f-vm-test-run-dokuwiki
```
Not mentioned in the PR message, but the existing dokuwiki nixos tests do pass.

Reviewed-by: haylinmoore <haylinmoore@users.noreply.github.com>
