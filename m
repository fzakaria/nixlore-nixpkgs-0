From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Thu, 11 Jun 2026 07:59:31 +0000
Message-ID: <479322.c4678432426@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#issuecomment-4678432426
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 5500570e9fb65725c44c627049b0404df7027596 broke `gccgo` (now in `master`) as https://hydra.nixos.org/build/329279072:

```
../../../gcc-15.2.0/libgo/go/runtime/ffi.go:19:26: error: use of undefined type '__ffi_type'
   19 | func ffi_type_pointer() *__ffi_type
      |                          ^
```
