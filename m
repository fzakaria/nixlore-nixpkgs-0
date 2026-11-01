From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.5.4 -> 1.5.5
Date: Sun, 01 Nov 2026 21:53:49 +0000
Message-ID: <581933.r5730451802@nixpkgs.nixlore.dev>
In-Reply-To: <581933@nixpkgs.nixlore.dev>
References: <581933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581933#pullrequestreview-5730451802
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run github:NixOS/nixpkgs/refs/pull/581933/head#apptainer -- exec $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/581933/head#apptainer.tests.image-hello-cowsay) hello
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
