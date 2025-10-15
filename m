From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Wed, 15 Oct 2025 16:39:53 +0000
Message-ID: <449689.c3407367091@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3407367091
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GBHU753 not sure what you're trying to do there, could you please post the command erroring out? Is the `flake.lock` up to date?

I have tested with the following on a `aarch64-darwin` machine:

```bash
nix build github:matteo-pacini/nixpkgs/gtk3-clang-fixes-2#gtk3-x11
```
