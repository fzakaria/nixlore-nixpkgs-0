From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: add baseline release
Date: Tue, 09 Sep 2025 23:55:40 +0000
Message-ID: <441599.c3272681780@nixpkgs.nixlore.dev>
In-Reply-To: <441599@nixpkgs.nixlore.dev>
References: <441599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441599#issuecomment-3272681780
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested that this works? IIRC the baseline binaries actually require AVX and the upstream response was a shrug. Since we need Bun to bootstrap Bun, there’s not much we can do without an upstream binary that doesn’t require AVX.

It says right in the code comments:

```nix
    # The baseline builds are no longer an option because they too now require avx support.
```
