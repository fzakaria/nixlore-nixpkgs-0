From: "techie2000" <techie2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electricsheep
Date: Wed, 26 Nov 2025 18:44:51 +0000
Message-ID: <465327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465327
X-GitHub-Login: techie2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Just a regular rebuild after a flake update (of a previously building instance with no previous errors)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314824961

### Relevant log output
```console
error: Cannot build '/nix/store/2jyw3vq0dvc96yy2v8kifc57yfmd050g-electricsheep-3.0.2-unstable-2024-02-13.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/mxzbhf4k410fxbjahplb1mhfhh57x6wq-electricsheep-3.0.2-unstable-2024-02-13
       Last 25 log lines:
       > ../ContentDecoder/ContentDecoder.h:104:25: error: 'avcodec_close' was not declared in this scope; did you mean 'avio_close'?
       >   104 |                         avcodec_close( m_pVideoCodecContext );
       >       |                         ^~~~~~~~~~~~~
       >       |                         avio_close
       > In file included from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/smart_ptr/detail/deprecated_macros.hpp:8,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/smart_ptr/detail/sp_counted_base.hpp:22,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:22,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/smart_ptr/shared_ptr.hpp:17,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/shared_ptr.hpp:17,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/date_time/time_clock.hpp:17,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/thread/thread_time.hpp:9,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/thread/lock_types.hpp:18,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/thread/pthread/thread_data.hpp:12,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/thread/thread_only.hpp:17,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/thread/thread.hpp:12,
       >                  from /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/thread.hpp:13,
       >                  from ../Common/Log.h:10,
       >                  from Player.cpp:35:
       > /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/detail/atomic_count.hpp: At global scope:
       > /nix/store/k0m9kall5vjhn60sqs8q9qfn31i4f31f-boost-1.87.0-dev/include/boost/detail/atomic_count.hpp:10:1: note: '#pragma message: This header is deprecated. Use <boost/smart_ptr/detail/atomic_count.hpp> instead.'
       >    10 | BOOST_HEADER_DEPRECATED("<boost/smart_ptr/detail/atomic_count.hpp>")
       >       | ^~~~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile:660: Player.o] Error 1
       > make[1]: Leaving directory '/build/source/client_generic/Client'
       > make: *** [Makefile:515: all-recursive] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465327
