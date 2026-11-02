From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] squashfuse: 0.6.2 -> 0.6.3
Date: Mon, 02 Nov 2026 20:19:12 +0000
Message-ID: <582190.r5742772656@nixpkgs.nixlore.dev>
In-Reply-To: <582190@nixpkgs.nixlore.dev>
References: <582190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582190#pullrequestreview-5742772656
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`apptainer.tests.image-hello-cowsay` built and ran successfully.

```
$ nix run github:NixOS/nixpkgs/refs/pull/582190/head#apptainer -- exec "$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/582190/head#apptainer.tests.image-hello-cowsay)" hello
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
