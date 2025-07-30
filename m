From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Building MSVC software natively
Date: Wed, 30 Jul 2025 21:18:19 +0000
Message-ID: <429679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429679
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nix on Windows Matrix](https://matrix.to/#/#windows:nixos.org)

It would be great if Nix could be used to cross-compile for MSVC. Currently Mingw is supported, but not all software supports Mingw, and not all end-users can link with the Mingw ABI (if the final artifact is a DLL). 

See the initial prototype: #72366, but this is a few years old. 

There is nothing stopping Nix from this since Clang supports the MSVC ABI, and LLD can link for MSVC as well. But there are several steps needed for this.

- [x] MSVC SDK #429005 
- [x] Fully support MSVC in lib/systems #429938
- [ ] Some sort of stdenv with Clang(-cl)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429679
