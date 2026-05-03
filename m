From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 16:21:07 +0000
Message-ID: <516146.c4366615982@nixpkgs.nixlore.dev>
In-Reply-To: <516146@nixpkgs.nixlore.dev>
References: <516146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516146#issuecomment-4366615982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the following error on x86_64-linux

```
> Configuring npm
> Validating consistency between /build/source/package-lock.json and /nix/store/h09kw8qw0dw0wk9y0a4jyzn2d10l9sik-vaultwarden-webvault-2026.4.1+0-npm-deps/package-lock.json
> Error: EOF while parsing a string at line 1 column 334
```
