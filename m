From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: fix stale patch url
Date: Tue, 07 Apr 2026 11:43:05 +0000
Message-ID: <507558.c4198693699@nixpkgs.nixlore.dev>
In-Reply-To: <507558@nixpkgs.nixlore.dev>
References: <507558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507558#issuecomment-4198693699
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I mixed the description with another build failure I had.

The hash currently on master is outdated:

```
nix build github:NixOS/nixpkgs/987687fd632e#openapi-generator-cli
error: hash mismatch in fixed-output derivation '/nix/store/mg5r1jn0h1ab24wp6k7r8vjfwzc7ddrj-23326.patch.drv':
         specified: sha256-s68VoIXSFGvGCaFtCUYkeoq+CgC+2gIdDIIsmn8uqyk=
            got:    sha256-E1VgtaIW1V+8ch2RpW850fVNl5Iqitjog+0b8DKFgZw=
error: Cannot build '/nix/store/c51sywpyl884cs2y3q64j6nnq072ixwq-openapi-generator-cli-7.21.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gyijxhi9gdrgqqjkfvqvqb82v8hkin60-openapi-generator-cli-7.21.0
error: Build failed due to failed dependency
```

And its referencing an unstable PR URL, which is also fixed by this change.
