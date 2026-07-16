From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tclPackages.expect: 5.45.4 -> 6.0a2 (top-level expect stays at version 5)
Date: Thu, 16 Jul 2026 06:41:33 +0000
Message-ID: <542204.c4988961774@nixpkgs.nixlore.dev>
In-Reply-To: <542204@nixpkgs.nixlore.dev>
References: <542204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542204#issuecomment-4988961774
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I launched nixpkgs-review against most direct revdeps of expect and dejagnu (found by grepping because [we don't have --depth](https://github.com/Mic92/nixpkgs-review/issues/554)). This resulted in a successful build of about a thousand intermediate packages.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542204 --package fcp --package pkcs11-provider --package libffiReal --package
conman --package roslyn-ls --package omnisharp-roslyn --package libffi --package exe2hex --package rancid
--package nano-syntax-highlighting --package swtpm --package bluespec --package monotone --package ltrace
--package tpm2-pkcs11 --package micro --package poke --package libffi_3_3 --package libapparmor --package
expect --package dwarf-therapist --package fetchsvnssh --package kerf --package gdb --package mailutils --
package dotnet-sdk --package dwz --package nixos-rebuild-ng --package gnat --package aircrack-ng --package
 dejagnu --package nano --package profanity`
Commit: `52aa59964f742cc382e8b6a144f8f17724201149`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:
                                                                                     22:03 [12/1840]
- aircrack-ng
- bluespec
- conman
- dejagnu
- dotnet-sdk
- dwarf-therapist
- dwz
- exe2hex
- expect
- fcp
- gdb
- gnat
- kerf
- libapparmor
- libffi
- libffi_3_3
- ltrace
- mailutils
- micro
- monotone
- nano
- nano-syntax-highlighting
- nixos-rebuild-ng
- omnisharp-roslyn
- pkcs11-provider
- poke
- profanity
- rancid
- roslyn-ls
- swtpm
- tpm2-pkcs11
