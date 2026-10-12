From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Mon, 12 Oct 2026 11:31:17 +0000
Message-ID: <571336.c6123395789@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6123395789
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> Running integration.rs (target/loongarch64-unknown-linux-gnu/release/deps/integration-a67eeb1b5b3415e4)
> skipping targets without both compiler and QEMU: x86_64, i686, aarch64, aarch64_be, arm, armeb, riscv64, riscv32, ppc, ppc64, ppc64le, sparc64, s390x, sh4, sh4aeb, m68k
> FAIL loongarch64:arch-loongarch64-mcmodel-extreme (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/arch-loongarch64-mcmodel-extreme.log)
> FAIL loongarch64:arch-loongarch64-relax-got-load (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/arch-loongarch64-relax-got-load.log)
> FAIL loongarch64:arch-loongarch64-relax-got-load2 (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/arch-loongarch64-relax-got-load2.log)
> FAIL loongarch64:arch-loongarch64-emit-relocs-tlsdesc-relax (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/arch-loongarch64-emit-relocs-tlsdesc-relax.log)
> FAIL loongarch64:arch-loongarch64-relax-tlsdesc (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/arch-loongarch64-relax-tlsdesc.log)
> FAIL loongarch64:arch-loongarch64-tlsdesc-extreme (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/arch-loongarch64-tlsdesc-extreme.log)
> completed 100/491
> FAIL loongarch64:icf (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/icf.log)
> completed 200/491
> completed 300/491
> completed 400/491
> FAIL loongarch64:range-extension-thunk5 [timeout] (/build/source/target/loongarch64-unknown-linux-gnu/release/mold-test/out/test/results/loongarch64/range-extension-thunk5.log)
> completed 491/491
> loongarch64: pass=418 skip=65 fail=8
> pass=418 skip=65 fail=8
> error: test failed, to rerun pass `-p mold-cli --test integration`
> ```

this mr would have success build on buildPhase, but on checkPhase it crashed with this error perhaps you guys have to disable the test? or perhaps there is something inherritly wrong with the test itself?
