From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.4.2 -> 4.6.0
Date: Mon, 02 Nov 2026 10:59:32 +0000
Message-ID: <582186.r5735527074@nixpkgs.nixlore.dev>
In-Reply-To: <582186@nixpkgs.nixlore.dev>
References: <582186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582186#pullrequestreview-5735527074
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run github:NixOS/nixpkgs/refs/pull/582186/head#singularity -- exec $(nix --refresh build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/582186/head#singularity.tests.image-hello-cowsay) hello
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
