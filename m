From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arrayfire: add OpenCL libs
Date: Mon, 21 Oct 2019 03:01:31 +0000
Message-ID: <71487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71487
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the `arrayfire` package does not provide the opencl libs, only the cuda ones.

**To Reproduce**
Build the arrayfire package and do:

```
$ ls /nix/store/hash-arrayfire/lib/
libafcpu.so        libafcuda.so        libaf.so
libafcpu.so.3      libafcuda.so.3      libaf.so.3
libafcpu.so.3.6.4  libafcuda.so.3.6.4  libaf.so.3.6.4
```

And note that `libafopencl.*` are note present.

**Metadata**
[chessai@chessai-kudu:~]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 20.03pre196725.94500c93dc2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre196725.94500c93dc2"`
 - channels(chessai): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: arrayfire
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71487
