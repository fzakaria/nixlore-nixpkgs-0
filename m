From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Release-26.05] singularity: 4.4.1 -> 4.4.2
Date: Mon, 02 Nov 2026 10:49:06 +0000
Message-ID: <582184.r5735410185@nixpkgs.nixlore.dev>
In-Reply-To: <582184@nixpkgs.nixlore.dev>
References: <582184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582184#pullrequestreview-5735410185
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run github:NixOS/nixpkgs/refs/pull/582184/head#singularity -- exec $(nix --refresh build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/582184/head#singularity.tests.image-hello-cowsay) hello
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
