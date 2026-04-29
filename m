From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlMinimal: 8.19.0 -> 8.20.0
Date: Wed, 29 Apr 2026 19:07:08 +0000
Message-ID: <514706.c4346743374@nixpkgs.nixlore.dev>
In-Reply-To: <514706@nixpkgs.nixlore.dev>
References: <514706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514706#issuecomment-4346743374
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build all tests, including `curlMinimal`, `curl` and `curlFull`

Only failures are:

```
error: Cannot build '/nix/store/p3gpvqraslk57fsygks5kkcqs10g6p0w-ocaml5.4.1-conduit-lwt-unix-8.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7c322q91hrsjq9dcilhw34ph5a671x1i-ocaml5.4.1-conduit-lwt-unix-8.0.0
error: Build failed due to failed dependency
error: Cannot build '/nix/store/jglk656bxxlq51pa6v5sybx75jbk9kjz-ocaml5.4.1-cohttp-lwt-unix-6.2.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ky9gxs8gd6aai4ha680bkj7vz2d8i4f3-ocaml5.4.1-cohttp-lwt-unix-6.2.1
error: Build failed due to failed dependency
error: Cannot build '/nix/store/s00fqwdaripz5v2y4iag1gm0iyrr0y9d-ocaml5.4.1-curly-0.3.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8x6448ijmgpqg675ck25s7pmx5gmb3sv-ocaml5.4.1-curly-0.3.0
error: Build failed due to failed dependency
```
due to ocaml5.4.1-ca-certs failing (probably unrelated?)
