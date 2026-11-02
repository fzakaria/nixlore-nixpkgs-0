From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfuse: 0.6.3 -> 0.6.5
Date: Mon, 02 Nov 2026 18:40:30 +0000
Message-ID: <581679.r5741532941@nixpkgs.nixlore.dev>
In-Reply-To: <581679@nixpkgs.nixlore.dev>
References: <581679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581679#pullrequestreview-5741532941
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apptainer image build and run successfully.

```console
$ nix run github:NixOS/nixpkgs/refs/pull/581679/head#apptainer -- exec "$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/refs/pull/581679/head#apptainer.tests.image-hello-cowsay)" hello
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```
