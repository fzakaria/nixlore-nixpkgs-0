From: "Ape" <Ape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openapi-generator-cli
Date: Tue, 14 Apr 2026 11:51:00 +0000
Message-ID: <505996.c4243639328@nixpkgs.nixlore.dev>
In-Reply-To: <505996@nixpkgs.nixlore.dev>
References: <505996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505996#issuecomment-4243639328
X-GitHub-Login: Ape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting

```
error: hash mismatch in fixed-output derivation '/nix/store/mg5r1jn0h1ab24wp6k7r8vjfwzc7ddrj-23326.patch.drv':
         specified: sha256-s68VoIXSFGvGCaFtCUYkeoq+CgC+2gIdDIIsmn8uqyk=
            got:    sha256-E1VgtaIW1V+8ch2RpW850fVNl5Iqitjog+0b8DKFgZw=
error: Cannot build '/nix/store/c51sywpyl884cs2y3q64j6nnq072ixwq-openapi-generator-cli-7.21.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gyijxhi9gdrgqqjkfvqvqb82v8hkin60-openapi-generator-cli-7.21.0
```

EDIT: Seems to be this: https://github.com/NixOS/nixpkgs/pull/507558
