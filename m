From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 16:26:53 +0000
Message-ID: <458071.c6345792996@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6345792996
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, `lsof` shows nothing:

```
> nix build .#bcachefs-tools --print-build-logs
...
bcachefs-tools> Running phase: fixupPhase
bcachefs-tools> XXX
bcachefs-tools> /nix/store/ms3x68j0nwbajgablqkn7v9a90vvk1ar-bcachefs-tools-1.32.1/sbin/bcachefs
bcachefs-tools> YYY
bcachefs-tools> shrinking RPATHs of ELF executables and libraries in /nix/store/ms3x68j0nwbajgablqkn7v9a90vvk1ar-bcachefs-tools-1.32.1
bcachefs-tools> shrinking /nix/store/ms3x68j0nwbajgablqkn7v9a90vvk1ar-bcachefs-tools-1.32.1/sbin/bcachefs
bcachefs-tools> patchelf: open: Text file busy
```
