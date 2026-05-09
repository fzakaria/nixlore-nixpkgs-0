From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.19.0 -> 0.21.2
Date: Sat, 09 May 2026 01:54:41 +0000
Message-ID: <508740.c4411029923@nixpkgs.nixlore.dev>
In-Reply-To: <508740@nixpkgs.nixlore.dev>
References: <508740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508740#issuecomment-4411029923
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508740`
Commit: `6f44f7e5e421f2f8e62bc16704b7777e5e0c161f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boundary

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boundary

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- boundary

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- boundary

---

boundary
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/6lyhs4gq59z1d42l5ssj3by33bdhbkrc-source
source root is source
Running phase: patchPhase
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-60084-3232376399/ in /nix/store/b248pixn69phjjwdqvh17y2w3qqpigcv-boundary-0.21.2...
Running phase: installCheckPhase
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        modernc.org/libc@v1.41.0/honnef.co/go/netdb/netdb.go:700 +0x713</pre>

---

boundary
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/likrs93hzjzx9mmha5hxlbr7ahyybx7x-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-57869-3086291812/ in /nix/store/887bx9c6ivapjkvwayap0g6r9dy8q0pc-boundary-0.21.2...
Running phase: installCheckPhase
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        modernc.org/libc@v1.41.0/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
