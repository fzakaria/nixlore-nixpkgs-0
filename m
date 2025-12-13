From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openutau: 0.1.529 -> 0.1.565
Date: Sat, 13 Dec 2025 00:03:36 +0000
Message-ID: <467767.c3648557167@nixpkgs.nixlore.dev>
In-Reply-To: <467767@nixpkgs.nixlore.dev>
References: <467767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467767#issuecomment-3648557167
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was removed from the queue due to some sort of Darwin flakeyness during nix installation (so certainly not this PR's fault). But I would like a successful darwin build before merging; just queued that up.
```
  ~~> Setting up the build user _nixbld1
  <dscl_cmd> DS Error: -14988 (eNotYetImplemented)
  create: DS error: eNotYetImplemented
```
