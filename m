From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-power: Switch to lomiri-qt6 attrset
Date: Sat, 27 Jun 2026 17:20:58 +0000
Message-ID: <533621.c4819674213@nixpkgs.nixlore.dev>
In-Reply-To: <533621@nixpkgs.nixlore.dev>
References: <533621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533621#issuecomment-4819674213
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure in merge queue looks unrelated.

```
warning: unable to download 'https://cache.nixos.org/nar/1kz8gjqcx81ym0pyrs6lar29xs04w0wy393nid49l9yqg9zbll0w.nar.zst': HTTP error 200 (curl error: Failure when receiving data from the peer); retrying from offset 21575868 in 309 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/1mpfq6gvicsqxwyb4hqcm4pqdif9kyn5snq6njrpz6dhv07f75vd.nar.zst': Failed sending data to the peer (55) OpenSSL SSL_read: OpenSSL/3.6.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0; retrying in 306 ms (attempt 1/5)
warning: unable to download 'https://cache.nixos.org/nar/0f89jm6d1j0d6w51a88x2rmqzsbpyaz0i01sl278iway63ay3mxj.nar.zst': HTTP error 200 (curl error: Failed sending data to the peer); retrying from offset 13667462 in 338 ms (attempt 1/5)
[...]
error: unable to download 'https://cache.nixos.org/nar/0f89jm6d1j0d6w51a88x2rmqzsbpyaz0i01sl278iway63ay3mxj.nar.zst': HTTP error 416
error: path '/nix/store/6plwsm6pkq79yjv4xvy8csk2pd4hzr67-perl-5.42.0' is required, but there is no substituter that can build it
error: some references of path '/nix/store/c3g361js93jz2xx8lx6mnmqg76lghxxh-autoconf-2.73' could not be realised
error: some references of path '/nix/store/6c9ac94g1wwn7rgghbhddpxsz4p5l24b-automake-1.18.1' could not be realised
error: some substitutes for the outputs of derivation '/nix/store/31ziv3nbs6zfwwl0n48v7cp04hn2zq82-autoconf-2.73.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
error: Cannot build '/nix/store/963nvnka6wpjmjajb9ncg32ric9xvn47-nixpkgs-tarball-26.11pre1234.abcdef.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1mywj16g99fcrp71kv9iidplr353ngff-nixpkgs-tarball-26.11pre1234.abcdef
```

Trying again…
