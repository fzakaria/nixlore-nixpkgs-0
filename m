From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make a library
Date: Thu, 30 Apr 2026 16:00:16 +0000
Message-ID: <515095.c4354036757@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095#issuecomment-4354036757
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pkpbynum, can you show me more how you intend to use it?

an overlay like this should suffice to my understanding:

```nix
final: prev: {
  nixos-test-driver = pkgs.callPackage ./my/completely/different/implementation { };
}
```
