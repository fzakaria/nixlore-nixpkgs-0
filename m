From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-11-07
Date: Mon, 09 Nov 2026 03:11:06 +0000
Message-ID: <584329.c6731309304@nixpkgs.nixlore.dev>
In-Reply-To: <584329@nixpkgs.nixlore.dev>
References: <584329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584329#issuecomment-6731309304
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears following this bump linux_xanmod_latest and linux_xanmod_stable fail to build

https://hydra.nixos.org/build/352616826
https://hydra.nixos.org/build/352616825

Because `tools-add-128-bit-integer-types-for-aarch64.patch` appears to already be applied?


```
Running phase: unpackPhase
unpacking source archive /nix/store/s3dq3rvy3g7fpd2b3461ahvssqnlcn9m-source
source root is source
Running phase: patchPhase
applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
patching file net/bridge/br_private.h
Hunk #1 succeeded at 53 with fuzz 2 (offset 14 lines).
applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
patching file security/keys/request_key.c
Hunk #1 succeeded at 117 (offset 3 lines).
applying patch /nix/store/fqmzvxyf7accjsm072c8rnyd6kri1kr4-tools-add-128-bit-integer-types-for-aarch64.patch
patching file tools/include/linux/types.h
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tools/include/linux/types.h.rej
```
