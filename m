From: "vorburger" <vorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ccache.nix: nix-ccache.pl is a shell script and fails wrapper integrity test
Date: Mon, 19 Oct 2026 16:18:29 +0000
Message-ID: <575747.c6271832386@nixpkgs.nixlore.dev>
In-Reply-To: <575747@nixpkgs.nixlore.dev>
References: <575747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575747#issuecomment-6271832386
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone else stumbling across this: Until #569444 is merged, at least one way to [work around](https://github.com/vorburger/nixfiles/commit/07cb39dac5aad6e42f685f4e90f098a6693f865f) this e.g. for https://github.com/vorburger/nixfiles/issues/40 is simply to:

```nix
security.wrappers.nix-ccache.enable = false;
```
