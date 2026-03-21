From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [25.11] anytype: 0.53.1 -> 0.54.9
Date: Sat, 21 Mar 2026 16:55:21 +0000
Message-ID: <501978.c4103716901@nixpkgs.nixlore.dev>
In-Reply-To: <501978@nixpkgs.nixlore.dev>
References: <501978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501978#issuecomment-4103716901
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501978`
Commit: [`6cd4878e149a3fdacf40df5f72004cb33b64a41b`](https://github.com/NixOS/nixpkgs/commit/6cd4878e149a3fdacf40df5f72004cb33b64a41b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cd4878e149a3fdacf40df5f72004cb33b64a41b..pull/501978/head))
Merge: [`794b7c7c542aa1b208e16b6db7ca2ba57e2f8627`](https://github.com/NixOS/nixpkgs/commit/794b7c7c542aa1b208e16b6db7ca2ba57e2f8627)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/23384164345

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- anytype
- anytype-heart

---

Error logs: `x86_64-linux`

anytype-heart
<pre>go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
go: downloading lukechampine.com/blake3 v1.4.1
go: downloading github.com/mailru/easyjson v0.7.7
go: downloading github.com/go-playground/locales v0.14.1
go: downloading go.opentelemetry.io/otel/metric v1.38.0
go: downloading github.com/polydawn/refmt v0.89.0
go: downloading github.com/go-logr/logr v1.4.3
go: downloading github.com/josharian/intern v1.0.0
go: downloading github.com/go-logr/stdr v1.2.2
go: downloading go.opentelemetry.io/auto/sdk v1.2.1
# github.com/anyproto/anytype-heart/cmd/grpcserver
/nix/store/bk33dfkdwk55fdz33md8fb5ig3dvgbny-go-1.25.7/share/go/pkg/tool/linux_amd64/link: running g++ failed: exit status 1
/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/g++ -m64 -o $WORK/b001/exe/a.out -Wl,--export-dynamic-symbol=_cgo_panic -Wl,--export-dynamic-symbol=_cgo_topofstack -Wl,--export-dynamic-symbol=authorizerTrampoline -Wl,--export-dynamic-symbol=callbackTrampoline -Wl,--export-dynamic-symbol=commitHookTrampoline -Wl,--export-dynamic-symbol=compareTrampoline -Wl,--export-dynamic-symbol=crosscall2 -Wl,--export-dynamic-symbol=doneTrampoline -Wl,--export-dynamic-symbol=preUpdateHookTrampoline -Wl,--export-dynamic-symbol=rollbackHookTrampoline -Wl,--export-dynamic-symbol=secp256k1GoPanicError -Wl,--export-dynamic-symbol=secp256k1GoPanicIllegal -Wl,--export-dynamic-symbol=stepTrampoline -Wl,--export-dynamic-symbol=updateHookTrampoline -Wl,--compress-debug-sections=zlib /build/go-link-735387409/go.o /build/go-link-735387409/000000.o /build/go-link-735387409/000001.o /build/go-link-735387409/000002.o /build/go-link-735387409/000003.o /build/go-link-735387409/000004.o /build/go-link-735387409/000005.o /build/go-link-735387409/000006.o /build/go-link-735387409/000007.o /build/go-link-735387409/000008.o /build/go-link-735387409/000009.o /build/go-link-735387409/000010.o /build/go-link-735387409/000011.o /build/go-link-735387409/000012.o /build/go-link-735387409/000013.o /build/go-link-735387409/000014.o /build/go-link-735387409/000015.o /build/go-link-735387409/000016.o /build/go-link-735387409/000017.o /build/go-link-735387409/000018.o /build/go-link-735387409/000019.o /build/go-link-735387409/000020.o /build/go-link-735387409/000021.o /build/go-link-735387409/000022.o /build/go-link-735387409/000023.o /build/go-link-735387409/000024.o /build/go-link-735387409/000025.o /build/go-link-735387409/000026.o /build/go-link-735387409/000027.o /build/go-link-735387409/000028.o /build/go-link-735387409/000029.o /build/go-link-735387409/000030.o /build/go-link-735387409/000031.o /build/go-link-735387409/000032.o /build/go-link-735387409/000033.o /build/go-link-735387409/000034.o /build/go-link-735387409/000035.o /build/go-link-735387409/000036.o /build/go-link-735387409/000037.o /build/go-link-735387409/000038.o /build/go-link-735387409/000039.o /build/go-link-735387409/000040.o /build/go-link-735387409/000041.o /build/go-link-735387409/000042.o /build/go-link-735387409/000043.o /build/go-link-735387409/000044.o /build/go-link-735387409/000045.o /build/go-link-735387409/000046.o /build/go-link-735387409/000047.o /build/go-link-735387409/000048.o /build/go-link-735387409/000049.o /build/go-link-735387409/000050.o /build/go-link-735387409/000051.o /build/go-link-735387409/000052.o /build/go-link-735387409/000053.o /build/go-link-735387409/000054.o /build/go-link-735387409/000055.o /build/go-link-735387409/000056.o /build/go-link-735387409/000057.o /build/go-link-735387409/000058.o /build/go-link-735387409/000059.o /build/go-link-735387409/000060.o /build/go-link-735387409/000061.o /build/go-link-735387409/000062.o /build/go-link-735387409/000063.o /build/go-link-735387409/000064.o /build/go-link-735387409/000065.o /build/go-link-735387409/000066.o /build/go-link-735387409/000067.o /build/go-link-735387409/000068.o /build/go-link-735387409/000069.o /build/go-link-735387409/000070.o /build/go-link-735387409/000071.o /build/go-link-735387409/000072.o /build/go-link-735387409/000073.o /build/go-link-735387409/000074.o /build/go-link-735387409/000075.o /build/go-link-735387409/000076.o /build/go-link-735387409/000077.o /build/go-link-735387409/000078.o /build/go-link-735387409/000079.o /build/go-link-735387409/000080.o /build/go-link-735387409/000081.o /build/go-link-735387409/000082.o /build/go-link-735387409/000083.o /build/go-link-735387409/000084.o /build/go-link-735387409/000085.o /build/go-link-735387409/000086.o /build/go-link-735387409/000087.o /build/go-link-735387409/000088.o /build/go-link-735387409/000089.o /build/go-link-735387409/000090.o /build/go-link-735387409/000091.o /build/go-link-735387409/000092.o /build/go-link-735387409/000093.o /build/go-link-735387409/000094.o /build/go-link-735387409/000095.o /build/go-link-735387409/000096.o /build/go-link-735387409/000097.o /build/go-link-735387409/000098.o /build/go-link-735387409/000099.o /build/go-link-735387409/000100.o /build/go-link-735387409/000101.o /build/go-link-735387409/000102.o /build/go-link-735387409/000103.o /build/go-link-735387409/000104.o /build/go-link-735387409/000105.o /build/go-link-735387409/000106.o /build/go-link-735387409/000107.o /build/go-link-735387409/000108.o /build/go-link-735387409/000109.o /build/go-link-735387409/000110.o /build/go-link-735387409/000111.o /build/go-link-735387409/000112.o /build/go-link-735387409/000113.o /build/go-link-735387409/000114.o /build/go-link-735387409/000115.o /build/go-link-735387409/000116.o /build/go-link-735387409/000117.o /build/go-link-735387409/000118.o /build/go-link-735387409/000119.o /build/go-link-735387409/000120.o /build/go-link-735387409/000121.o /build/go-link-735387409/000122.o /build/go-link-735387409/000123.o /build/go-link-735387409/000124.o /build/go-link-735387409/000125.o /build/go-link-735387409/000126.o /build/go-link-735387409/000127.o /build/go-link-735387409/000128.o /build/go-link-735387409/000129.o /build/go-link-735387409/000130.o /build/go-link-735387409/000131.o /build/go-link-735387409/000132.o /build/go-link-735387409/000133.o /build/go-link-735387409/000134.o /build/go-link-735387409/000135.o /build/go-link-735387409/000136.o /build/go-link-735387409/000137.o /build/go-link-735387409/000138.o /build/go-link-735387409/000139.o /build/go-link-735387409/000140.o /build/go-link-735387409/000141.o /build/go-link-735387409/000142.o /build/go-link-735387409/000143.o /build/go-link-735387409/000144.o /build/go-link-735387409/000145.o /build/go-link-735387409/000146.o /build/go-link-735387409/000147.o /build/go-link-735387409/000148.o /build/go-link-735387409/000149.o /build/go-link-735387409/000150.o /build/go-link-735387409/000151.o /build/go-link-735387409/000152.o /build/go-link-735387409/000153.o /build/go-link-735387409/000154.o /build/go-link-735387409/000155.o /build/go-link-735387409/000156.o /build/go-link-735387409/000157.o /build/go-link-735387409/000158.o /build/go-link-735387409/000159.o /build/go-link-735387409/000160.o /build/go-link-735387409/000161.o /build/go-link-735387409/000162.o /build/go-link-735387409/000163.o /build/go-link-735387409/000164.o /build/go-link-735387409/000165.o /build/go-link-735387409/000166.o /build/go-link-735387409/000167.o /build/go-link-735387409/000168.o /build/go-link-735387409/000169.o /build/go-link-735387409/000170.o /build/go-link-735387409/000171.o /build/go-link-735387409/000172.o /build/go-link-735387409/000173.o /build/go-link-735387409/000174.o /build/go-link-735387409/000175.o /build/go-link-735387409/000176.o /build/go-link-735387409/000177.o /build/go-link-735387409/000178.o /build/go-link-735387409/000179.o /build/go-link-735387409/000180.o /build/go-link-735387409/000181.o /build/go-link-735387409/000182.o /build/go-link-735387409/000183.o -O2 -g -lresolv -O2 -g -lpthread -O2 -g -O2 -g -L/build/source/pkg/lib/localstore/ftsearch/../../../../deps/libs/linux-amd64-musl -Wl,--allow-multiple-definition -ltantivy_go -lm -O2 -g -O2 -g -lm -O2 -g -Wl,--allow-multiple-definition -ltantivy_go -lm -O2 -g -ldl -O2 -g -O2 -g -no-pie
/nix/store/sfjv70z6qr9mlf94zkjm9nw6bsdbplq1-binutils-2.44/bin/ld: /build/go-link-735387409/000159.o: in function `_cgo_61aa72a28536_Cfunc_context_search_fast_field&#x27;:
/tmp/go-build/cgo-gcc-prolog:64:(.text+0x3c): undefined reference to `context_search_fast_field&#x27;
/nix/store/sfjv70z6qr9mlf94zkjm9nw6bsdbplq1-binutils-2.44/bin/ld: /build/go-link-735387409/000159.o: in function `_cgo_61aa72a28536_Cfunc_context_search_fast_field_json&#x27;:
/tmp/go-build/cgo-gcc-prolog:89:(.text+0xa6): undefined reference to `context_search_fast_field_json&#x27;
/nix/store/sfjv70z6qr9mlf94zkjm9nw6bsdbplq1-binutils-2.44/bin/ld: /build/go-link-735387409/000159.o: in function `_cgo_61aa72a28536_Cfunc_fast_field_values_free&#x27;:
/tmp/go-build/cgo-gcc-prolog:105:(.text+0xe8): undefined reference to `fast_field_values_free&#x27;
collect2: error: ld returned 1 exit status</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- anytype
- anytype-heart

---

Error logs: `aarch64-linux`

anytype-heart
<pre>go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
go: downloading lukechampine.com/blake3 v1.4.1
go: downloading github.com/go-playground/locales v0.14.1
go: downloading github.com/mailru/easyjson v0.7.7
go: downloading github.com/go-logr/logr v1.4.3
go: downloading go.opentelemetry.io/otel/metric v1.38.0
go: downloading github.com/polydawn/refmt v0.89.0
go: downloading github.com/josharian/intern v1.0.0
go: downloading github.com/go-logr/stdr v1.2.2
go: downloading go.opentelemetry.io/auto/sdk v1.2.1
# github.com/anyproto/anytype-heart/cmd/grpcserver
/nix/store/a9diqdqgsg2pg2yzg53kn08g0aslnklz-go-1.25.7/share/go/pkg/tool/linux_arm64/link: running g++ failed: exit status 1
/nix/store/c461wmk9d7r3vxxl10av8mmy2hndh1cy-gcc-wrapper-14.3.0/bin/g++ -o $WORK/b001/exe/a.out -Wl,--export-dynamic-symbol=_cgo_panic -Wl,--export-dynamic-symbol=_cgo_topofstack -Wl,--export-dynamic-symbol=authorizerTrampoline -Wl,--export-dynamic-symbol=callbackTrampoline -Wl,--export-dynamic-symbol=commitHookTrampoline -Wl,--export-dynamic-symbol=compareTrampoline -Wl,--export-dynamic-symbol=crosscall2 -Wl,--export-dynamic-symbol=doneTrampoline -Wl,--export-dynamic-symbol=preUpdateHookTrampoline -Wl,--export-dynamic-symbol=rollbackHookTrampoline -Wl,--export-dynamic-symbol=secp256k1GoPanicError -Wl,--export-dynamic-symbol=secp256k1GoPanicIllegal -Wl,--export-dynamic-symbol=stepTrampoline -Wl,--export-dynamic-symbol=updateHookTrampoline -Wl,--compress-debug-sections=zlib /build/go-link-1135685157/go.o /build/go-link-1135685157/000000.o /build/go-link-1135685157/000001.o /build/go-link-1135685157/000002.o /build/go-link-1135685157/000003.o /build/go-link-1135685157/000004.o /build/go-link-1135685157/000005.o /build/go-link-1135685157/000006.o /build/go-link-1135685157/000007.o /build/go-link-1135685157/000008.o /build/go-link-1135685157/000009.o /build/go-link-1135685157/000010.o /build/go-link-1135685157/000011.o /build/go-link-1135685157/000012.o /build/go-link-1135685157/000013.o /build/go-link-1135685157/000014.o /build/go-link-1135685157/000015.o /build/go-link-1135685157/000016.o /build/go-link-1135685157/000017.o /build/go-link-1135685157/000018.o /build/go-link-1135685157/000019.o /build/go-link-1135685157/000020.o /build/go-link-1135685157/000021.o /build/go-link-1135685157/000022.o /build/go-link-1135685157/000023.o /build/go-link-1135685157/000024.o /build/go-link-1135685157/000025.o /build/go-link-1135685157/000026.o /build/go-link-1135685157/000027.o /build/go-link-1135685157/000028.o /build/go-link-1135685157/000029.o /build/go-link-1135685157/000030.o /build/go-link-1135685157/000031.o /build/go-link-1135685157/000032.o /build/go-link-1135685157/000033.o /build/go-link-1135685157/000034.o /build/go-link-1135685157/000035.o /build/go-link-1135685157/000036.o /build/go-link-1135685157/000037.o /build/go-link-1135685157/000038.o /build/go-link-1135685157/000039.o /build/go-link-1135685157/000040.o /build/go-link-1135685157/000041.o /build/go-link-1135685157/000042.o /build/go-link-1135685157/000043.o /build/go-link-1135685157/000044.o /build/go-link-1135685157/000045.o /build/go-link-1135685157/000046.o /build/go-link-1135685157/000047.o /build/go-link-1135685157/000048.o /build/go-link-1135685157/000049.o /build/go-link-1135685157/000050.o /build/go-link-1135685157/000051.o /build/go-link-1135685157/000052.o /build/go-link-1135685157/000053.o /build/go-link-1135685157/000054.o /build/go-link-1135685157/000055.o /build/go-link-1135685157/000056.o /build/go-link-1135685157/000057.o /build/go-link-1135685157/000058.o /build/go-link-1135685157/000059.o /build/go-link-1135685157/000060.o /build/go-link-1135685157/000061.o /build/go-link-1135685157/000062.o /build/go-link-1135685157/000063.o /build/go-link-1135685157/000064.o /build/go-link-1135685157/000065.o /build/go-link-1135685157/000066.o /build/go-link-1135685157/000067.o /build/go-link-1135685157/000068.o /build/go-link-1135685157/000069.o /build/go-link-1135685157/000070.o /build/go-link-1135685157/000071.o /build/go-link-1135685157/000072.o /build/go-link-1135685157/000073.o /build/go-link-1135685157/000074.o /build/go-link-1135685157/000075.o /build/go-link-1135685157/000076.o /build/go-link-1135685157/000077.o /build/go-link-1135685157/000078.o /build/go-link-1135685157/000079.o /build/go-link-1135685157/000080.o /build/go-link-1135685157/000081.o /build/go-link-1135685157/000082.o /build/go-link-1135685157/000083.o /build/go-link-1135685157/000084.o /build/go-link-1135685157/000085.o /build/go-link-1135685157/000086.o /build/go-link-1135685157/000087.o /build/go-link-1135685157/000088.o /build/go-link-1135685157/000089.o /build/go-link-1135685157/000090.o /build/go-link-1135685157/000091.o /build/go-link-1135685157/000092.o /build/go-link-1135685157/000093.o /build/go-link-1135685157/000094.o /build/go-link-1135685157/000095.o /build/go-link-1135685157/000096.o /build/go-link-1135685157/000097.o /build/go-link-1135685157/000098.o /build/go-link-1135685157/000099.o /build/go-link-1135685157/000100.o /build/go-link-1135685157/000101.o /build/go-link-1135685157/000102.o /build/go-link-1135685157/000103.o /build/go-link-1135685157/000104.o /build/go-link-1135685157/000105.o /build/go-link-1135685157/000106.o /build/go-link-1135685157/000107.o /build/go-link-1135685157/000108.o /build/go-link-1135685157/000109.o /build/go-link-1135685157/000110.o /build/go-link-1135685157/000111.o /build/go-link-1135685157/000112.o /build/go-link-1135685157/000113.o /build/go-link-1135685157/000114.o /build/go-link-1135685157/000115.o /build/go-link-1135685157/000116.o /build/go-link-1135685157/000117.o /build/go-link-1135685157/000118.o /build/go-link-1135685157/000119.o /build/go-link-1135685157/000120.o /build/go-link-1135685157/000121.o /build/go-link-1135685157/000122.o /build/go-link-1135685157/000123.o /build/go-link-1135685157/000124.o /build/go-link-1135685157/000125.o /build/go-link-1135685157/000126.o /build/go-link-1135685157/000127.o /build/go-link-1135685157/000128.o /build/go-link-1135685157/000129.o /build/go-link-1135685157/000130.o /build/go-link-1135685157/000131.o /build/go-link-1135685157/000132.o /build/go-link-1135685157/000133.o /build/go-link-1135685157/000134.o /build/go-link-1135685157/000135.o /build/go-link-1135685157/000136.o /build/go-link-1135685157/000137.o /build/go-link-1135685157/000138.o /build/go-link-1135685157/000139.o /build/go-link-1135685157/000140.o /build/go-link-1135685157/000141.o /build/go-link-1135685157/000142.o /build/go-link-1135685157/000143.o /build/go-link-1135685157/000144.o /build/go-link-1135685157/000145.o /build/go-link-1135685157/000146.o /build/go-link-1135685157/000147.o /build/go-link-1135685157/000148.o /build/go-link-1135685157/000149.o /build/go-link-1135685157/000150.o /build/go-link-1135685157/000151.o /build/go-link-1135685157/000152.o /build/go-link-1135685157/000153.o /build/go-link-1135685157/000154.o /build/go-link-1135685157/000155.o /build/go-link-1135685157/000156.o /build/go-link-1135685157/000157.o /build/go-link-1135685157/000158.o /build/go-link-1135685157/000159.o /build/go-link-1135685157/000160.o /build/go-link-1135685157/000161.o /build/go-link-1135685157/000162.o /build/go-link-1135685157/000163.o /build/go-link-1135685157/000164.o /build/go-link-1135685157/000165.o /build/go-link-1135685157/000166.o /build/go-link-1135685157/000167.o /build/go-link-1135685157/000168.o /build/go-link-1135685157/000169.o /build/go-link-1135685157/000170.o /build/go-link-1135685157/000171.o /build/go-link-1135685157/000172.o /build/go-link-1135685157/000173.o /build/go-link-1135685157/000174.o /build/go-link-1135685157/000175.o /build/go-link-1135685157/000176.o /build/go-link-1135685157/000177.o /build/go-link-1135685157/000178.o /build/go-link-1135685157/000179.o /build/go-link-1135685157/000180.o /build/go-link-1135685157/000181.o /build/go-link-1135685157/000182.o /build/go-link-1135685157/000183.o -O2 -g -lresolv -O2 -g -lpthread -O2 -g -O2 -g -L/build/source/pkg/lib/localstore/ftsearch/../../../../deps/libs/linux-arm64-musl -Wl,--allow-multiple-definition -ltantivy_go -lm -O2 -g -O2 -g -lm -O2 -g -Wl,--allow-multiple-definition -ltantivy_go -lm -O2 -g -ldl -O2 -g -O2 -g -no-pie
/nix/store/9di845l0l2r6jlkjazcz7zf9vvr4f559-binutils-2.44/bin/ld: /build/go-link-1135685157/000159.o: in function `_cgo_61aa72a28536_Cfunc_context_search_fast_field&#x27;:
/tmp/go-build/cgo-gcc-prolog:64:(.text+0x3c): undefined reference to `context_search_fast_field&#x27;
/nix/store/9di845l0l2r6jlkjazcz7zf9vvr4f559-binutils-2.44/bin/ld: /build/go-link-1135685157/000159.o: in function `_cgo_61aa72a28536_Cfunc_context_search_fast_field_json&#x27;:
/tmp/go-build/cgo-gcc-prolog:89:(.text+0xcc): undefined reference to `context_search_fast_field_json&#x27;
/nix/store/9di845l0l2r6jlkjazcz7zf9vvr4f559-binutils-2.44/bin/ld: /build/go-link-1135685157/000159.o: in function `_cgo_61aa72a28536_Cfunc_fast_field_values_free&#x27;:
/tmp/go-build/cgo-gcc-prolog:105:(.text+0x130): undefined reference to `fast_field_values_free&#x27;
collect2: error: ld returned 1 exit status</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
