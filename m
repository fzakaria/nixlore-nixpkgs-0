From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcards: init at 0.5.0
Date: Fri, 30 Oct 2026 00:06:55 +0000
Message-ID: <580516.c6511523572@nixpkgs.nixlore.dev>
In-Reply-To: <580516@nixpkgs.nixlore.dev>
References: <580516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580516#issuecomment-6511523572
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built locally on `x86_64-linux` and tested - works okay.
> 
> Please mark this as broken on Darwin, as 10 tests failed when trying to build it on `aarch64-darwin`.

The update to allow networking on Darwin in the sandbox fixes 9 of the 10 failing tests.

```rust
thread 'media::resolve::tests::test_relative_paths_cant_leave_collection_root' (58548) panicked at src/media/resolve.rs:367:9:
assertion `left == right` failed
  left: Err(InvalidPath)
  right: Err(OutsideCollection)
```
