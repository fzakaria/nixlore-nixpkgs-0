From: "tuxflo" <tuxflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb-compass: Not able to run since latest update
Date: Wed, 19 Aug 2026 22:12:21 +0000
Message-ID: <554488.c5348630942@nixpkgs.nixlore.dev>
In-Reply-To: <554488@nixpkgs.nixlore.dev>
References: <554488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554488#issuecomment-5348630942
X-GitHub-Login: tuxflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a test with the unstable version:
```
nix run --impure "github:nixos/nixpkgs/nixpkgs-unstable#mongodb-compass"
```
and this is working too. So only the current version in 26.05 is broken.
