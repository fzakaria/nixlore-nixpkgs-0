From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Mon, 08 Jun 2026 22:17:08 +0000
Message-ID: <527809.c4654027854@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4654027854
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok nixpkgs-review is sad but also I'm getting a sha mismatch now if I just build normally

```
super-productivity-deps> buildPhase completed in 1 minutes 20 seconds
super-productivity-deps> Running phase: fixupPhase
super-productivity-deps> shrinking RPATHs of ELF executables and libraries in /nix/store/0zimafc0faknk16nhv017ipvrx8pcf28-super-productivity-deps-18.9.1
super-productivity-deps> checking for references to /build/ in /nix/store/0zimafc0faknk16nhv017ipvrx8pcf28-super-productivity-deps-18.9.1...
super-productivity-deps> patching script interpreter paths in /nix/store/0zimafc0faknk16nhv017ipvrx8pcf28-super-productivity-deps-18.9.1
error: hash mismatch in fixed-output derivation '/nix/store/ybha47bw7s3imc0i8s7l4i3ffmaalyx1-super-productivity-deps-18.9.1.drv':
           likely URL: (unknown)
            specified: sha256-xfLhEfVH/JyTXqfaZCtTYjaNdhQaX43TC7NYDZ8qJ8U=
                  got: sha256-JVw/mLzgV1nPU5401oAdWpBl7BLFFwoXtt3VadpiIuw=
        expected path: /nix/store/0zimafc0faknk16nhv017ipvrx8pcf28-super-productivity-deps-18.9.1
             got path: /nix/store/s6qcwwhzyafvp6pa0b7pa5fbyjik3cbz-super-productivity-deps-18.9.1
error: 1 dependencies of derivation '/nix/store/6lrp4vbsdnwcp74h7kygibmrxh0mhvdg-super-productivity-18.9.1.drv' failed to build
```
