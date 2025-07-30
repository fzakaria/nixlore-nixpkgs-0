From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-vendor-util: tolerate existing dirs
Date: Wed, 30 Jul 2025 21:29:01 +0000
Message-ID: <429681.c3137881253@nixpkgs.nixlore.dev>
In-Reply-To: <429681@nixpkgs.nixlore.dev>
References: <429681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429681#issuecomment-3137881253
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I validate the before and after? Do I build and run the vm? Could you give me the corresponding command?

```sh
nix run .#vm
nix build .#vm-stable # I only build this one, did not run
```

Both seem to work for the current main rev: fef2d0c78c4e4d6c600a88795af193131ff51bdc.
