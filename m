From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcraft: init at 0.14.0
Date: Thu, 08 Oct 2026 11:32:55 +0000
Message-ID: <571437.r5455897458@nixpkgs.nixlore.dev>
In-Reply-To: <571437@nixpkgs.nixlore.dev>
References: <571437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571437#pullrequestreview-5455897458
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
  printcraft>    Compiling rten-gemm v0.26.0
  printcraft> error: intrinsic signature mismatch for `llvm.x86.avx512.vpdpbusd.512`: expected signature `<16 x i32> (<16 x i32>, <16 x i32>, <16 x i32>)`, found `<16 x i32> (<16 x i32>, <64 x i8>, <64 x i8>)`
  printcraft>  --> /rustc/48a229ceaefd4985c50990b14116b6d856af0985/library/core/src/../../stdarch/crates/core_arch/src/x86/avx512vnni.rs:892:4
  printcraft> 
  printcraft> error: could not compile `rten-gemm` (lib) due to 1 previous error
```
[Build log](https://github.com/airone01/nixpkgs-review-gha/actions/runs/37768796254/job/113282991316).
