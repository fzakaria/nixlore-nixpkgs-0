From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Thu, 30 Apr 2026 11:45:37 +0000
Message-ID: <512924.c4352172191@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#issuecomment-4352172191
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `ocamlPackages.frama-c-luncov`:
> 
> ```
> File "commons.ml", line 33, characters 11-15:
> 33 |   | Const (CStr str) -> Some str
>                 ^^^^
> Error: This variant pattern is expected to have type
>          Frama_c_kernel.Cil_types.constant
>        There is no constructor CStr within type Frama_c_kernel.Cil_types.constant
> ```

LUncov seems to support Frama-C up to version 31. Should we keep Frama-C 31 around (`frama-c_31` ?), wait until upstream fixes it, or patch it here?
