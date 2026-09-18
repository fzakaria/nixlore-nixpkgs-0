From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer-overriden-nixos: 1.5.0 -> 1.5.1
Date: Fri, 18 Sep 2026 07:46:53 +0000
Message-ID: <517566.r5245460436@nixpkgs.nixlore.dev>
In-Reply-To: <517566@nixpkgs.nixlore.dev>
References: <517566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517566#pullrequestreview-5245460436
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
❯ nix run github:NixOS/nixpkgs/refs/pull/517566/head#apptainer exec $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/517566/head#apptainer.tests.image-hello-cowsay) hello
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
