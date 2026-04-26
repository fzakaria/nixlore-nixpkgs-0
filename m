From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: better meta.position for writeTextFile, writeShellApplication, concatTextFile
Date: Sun, 26 Apr 2026 08:10:56 +0000
Message-ID: <505092.c4321596008@nixpkgs.nixlore.dev>
In-Reply-To: <505092@nixpkgs.nixlore.dev>
References: <505092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505092#issuecomment-4321596008
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good.

The example provided in the PR description seems already working before applying this change. Is there a specific way to run the example and reproduce the issue?

```console
$ nix eval -f /dev/shm/test.nix
"/dev/shm/test.nix:6"
```
