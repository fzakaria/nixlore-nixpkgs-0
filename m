From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] squashfuse: 0.6.1 -> 0.6.2
Date: Mon, 02 Nov 2026 09:32:46 +0000
Message-ID: <581973.r5734489313@nixpkgs.nixlore.dev>
In-Reply-To: <581973@nixpkgs.nixlore.dev>
References: <581973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581973#pullrequestreview-5734489313
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run github:NixOS/nixpkgs/refs/pull/581973/head#apptainer -- exec "$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/581973/head#apptainer.tests.image-hello-cowsay)" hello
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
