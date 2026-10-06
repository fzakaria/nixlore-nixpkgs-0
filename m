From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamedig: init at 5.3.3-unstable-2026-11-16
Date: Tue, 06 Oct 2026 09:42:49 +0000
Message-ID: <467867.r5426461798@nixpkgs.nixlore.dev>
In-Reply-To: <467867@nixpkgs.nixlore.dev>
References: <467867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467867#pullrequestreview-5426461798
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

Building fails for me on aarch64-linux; I've not investigated what's going wrong before this PR can be merged, but that clearly needs to be resolved as well as the version number patch I've suggested.

```
building '/nix/store/vnc7z3hn9p0m2qzzf3yrc2209xvd9d2r-gamedig-unstable-2026-05-26.drv'...
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/51dv38vkvlrs0wjy48xayls53kwxb4im-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/csxsy7gfkn219s9igwf7r5n2zbmqjmiq-gamedig-unstable-2026-05-26-npm-deps/package-lock.json

thread 'main' (23) panicked at src/main.rs:326:58:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Not being able to build means I'm also not able to check the package behaviour, but the packaging code otherwise looks reasonable to me and I'm happy with this package being part of Nixpkgs.
