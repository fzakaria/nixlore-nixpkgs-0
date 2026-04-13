From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexter: init at 0.5.3
Date: Mon, 13 Apr 2026 20:29:44 +0000
Message-ID: <509632.c4239420385@nixpkgs.nixlore.dev>
In-Reply-To: <509632@nixpkgs.nixlore.dev>
References: <509632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509632#issuecomment-4239420385
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509632`
Commit: `f2702292d356120c6c3fff915d2d0738d16543c9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dexter

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dexter

---

Error logs: `aarch64-linux`

dexter
<pre>io.copyBuffer({0x19b3c0, 0x8d8551045d0}, {0x19b038, 0x8d855106060}, {0x0, 0x0, 0x0})
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/io/io.go:415 +0x14c
io.Copy(...)
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/io/io.go:388
os.genericWriteTo(0x8d855106060?, {0x19b3c0?, 0x8d8551045d0?})
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/os/file.go:295 +0x44
os.(*File).WriteTo(0x8d855106060, {0x19b3c0, 0x8d8551045d0})
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/os/file.go:273 +0x9c
io.copyBuffer({0x19b3c0, 0x8d8551045d0}, {0x19b0b8, 0x8d855106060}, {0x0, 0x0, 0x0})
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/io/io.go:411 +0x98
io.Copy(...)
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/io/io.go:388
os/exec.(*Cmd).writerDescriptor.func1()
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/os/exec/exec.go:602 +0x40
os/exec.(*Cmd).Start.func2(0x8d855146248?)
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/os/exec/exec.go:757 +0x30
created by os/exec.(*Cmd).Start in goroutine 33
	/nix/store/rz1pqbm5z3zfby250i0djfmfzzj7khg9-go-1.26.1/share/go/src/os/exec/exec.go:756 +0x6c8
FAIL	github.com/remoteoss/dexter	600.365s
FAIL</pre>
