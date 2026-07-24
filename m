From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl 2.4.6
Date: Fri, 24 Jul 2026 00:00:19 +0000
Message-ID: <544703.c5064714370@nixpkgs.nixlore.dev>
In-Reply-To: <544703@nixpkgs.nixlore.dev>
References: <544703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544703#issuecomment-5064714370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
8752988+  365714  0.0  0.0 1263416   16 ?        D    Jul16   0:03 /build/sbcl-2.4.6/tests/../src/runtime/sbcl --lose-on-corruption --core /build/sbcl-2.4.6/tests/../output/sbcl.core --disable-ldb --noinform --no-sysinit --no-userinit --noprint --disable-debugger --eval (setf sb-ext:*evaluator-mode* :compile) --load ../tools-for-build/elftool --eval (sb-editcore:move-dynamic-code-to-text-space "../output/sbcl.core" "/build/elf-sans-immobile-test-75617/elf-sans-immobile-test-patched.core") --eval (sb-editcore:redirect-text-space-calls "/build/elf-sans-immobile-test-75617/elf-sans-immobile-test-patched.core") --eval (sb-editcore:split-core "/build/elf-sans-immobile-test-75617/elf-sans-immobile-test-patched.core" "/build/elf-sans-immobile-test-75617/elf-sans-immobile-test-src.s") --quit
8725463+ 3449556  0.0  0.0 1263424   16 ?        D    Jul21   0:03 /build/sbcl-2.4.6/tests/../src/runtime/sbcl --lose-on-corruption --core /build/sbcl-2.4.6/tests/../output/sbcl.core --disable-ldb --noinform --no-sysinit --no-userinit --noprint --disable-debugger --eval (setf sb-ext:*evaluator-mode* :compile) --load ../tools-for-build/elftool --eval (sb-editcore:move-dynamic-code-to-text-space "../output/sbcl.core" "/build/elf-sans-immobile-test-75587/elf-sans-immobile-test-patched.core") --eval (sb-editcore:redirect-text-space-calls "/build/elf-sans-immobile-test-75587/elf-sans-immobile-test-patched.core") --eval (sb-editcore:split-core "/build/elf-sans-immobile-test-75587/elf-sans-immobile-test-patched.core" "/build/elf-sans-immobile-test-75587/elf-sans-immobile-test-src.s") --quit
```

The two builds are deadlocked and unkillable.
