From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver_5: 5.7.7 -> 5.7.8
Date: Wed, 05 Aug 2026 13:28:11 +0000
Message-ID: <549476.c5192341225@nixpkgs.nixlore.dev>
In-Reply-To: <549476@nixpkgs.nixlore.dev>
References: <549476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549476#issuecomment-5192341225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably local networking is not allowed in the sandbox
```
 knot-resolver_5> Running phase: installCheckPhase
  knot-resolver_5> ninja: Entering directory `/nix/build/nix-7690-2960256845/knot-resolver-5.7.8/build'
  knot-resolver_5> ninja: no work to do.
  knot-resolver_5>  1/35 postinstall+config - knot-resolver:config.controlsock                OK              0.87s
  knot-resolver_5>  2/35 postinstall+config - knot-resolver:config.krprint                    OK              0.23s
  knot-resolver_5>  3/35 postinstall+config - knot-resolver:config.log                        OK              0.18s
  knot-resolver_5>  4/35 postinstall+config - knot-resolver:config.ta                         OK              0.13s
  knot-resolver_5>  5/35 postinstall+config+y2k38 - knot-resolver:config.ta_bootstrap         SKIP            0.08s   exit status 77
  knot-resolver_5>  6/35 postinstall+config - knot-resolver:config.dns64                      OK              0.15s
  knot-resolver_5>  7/35 postinstall+config - knot-resolver:config.cache.clear                OK              1.87s
  knot-resolver_5>  8/35 postinstall+config - knot-resolver:config.zimport                    OK              1.96s
  knot-resolver_5>  9/35 postinstall+config - knot-resolver:config.renumber                   OK              0.15s
  knot-resolver_5> 10/35 postinstall+config - knot-resolver:config.daf                        OK              0.14s
  knot-resolver_5> 11/35 postinstall+config - knot-resolver:config.hints                      OK              0.12s
  knot-resolver_5> 12/35 postinstall+config - knot-resolver:config.daf_http                   FAIL            0.34s   exit status 1
  knot-resolver_5> >>> TEST_FILE=/nix/build/nix-7690-2960256845/knot-resolver-5.7.8/modules/daf/daf_http.test.lua KRESD_NO_LISTEN=1 PATH=/nix/store/nhg9hvpx5x8b27srvk1s768nfa39lqnm-knot-resolver_5-5.7.8/sbin:/nix/store/xnfaxman2s69fzbiqg3xy9rmwrg49lwk-pkg-config-wrapper-0.29.2/bin:/nix/store/jhw4pzkn3ahb1jlcgwwax3vmfn2k45vm-meson-1.10.2/bin:/nix/store/7k28pkdms9i9bzm4aia91ykwlc5iv3f4-ninja-1.13.2/bin:/nix/store/ixlwfvqx7iifqvbmywgx4qycxw66cbnm-which-2.25/bin:/nix/store/bpb2b91gi2kc6f7bcfiqxzppgawj5l3k-luajit-2.1.1774638290/bin:/nix/store/368yzvl2kg88xpn0x3lv5a91gji3rc2g-clang-wrapper-21.1.8/bin:/nix/store/xmpb2wxf3lybaijcc8lz8vximsjbhdf5-clang-21.1.8/bin:/nix/store/f0100xb3jh1wz822ngh721h898nqpwj7-coreutils-9.11/bin:/nix/store/rwmjqvcnj754z3mgngs6lhxd4khgs616-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/5ncl7slkh9dxnl4n7a57d1dmys7fpfmk-cctools-binutils-darwin-1010.6/bin:/nix/store/g6n2v417ys7wm6ap89lf65qmfazjr8m6-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/c2sj5c1rnbim1bl1xvr1n2k7885g6kb5-knot-dns-3.5.6-bin/bin:/nix/store/j2y3lvxmlmv918gn7fd5fs65yrwrawgb-nettle-3.10.2-dev/bin:/nix/store/650133mxi1q0z4238crdj966xg76gmv0-gnutls-3.8.13-bin/bin:/nix/store/653smarw0ry0snbvn8r967zbkq6xxhsd-lmdb-0.9.35-bin/bin:/nix/store/r5m5f0cmh8ap9hbp1lp325xhcag1pdjk-jemalloc-5.3.1/bin:/nix/store/8jhji46fm67n7siwvpcj2rd7bh4appyh-nghttp2-1.69.0/bin:/nix/store/ygy8km93vy5g983b5g9bhd5b9kg1qd9s-fstrm-0.6.1-bin/bin:/nix/store/iavdfv49pjyb010n45camd67c2ac9sz0-protobuf-c-1.5.2/bin:/nix/store/jspv3c5l2zx4kiwzhq0zgxcwp34cqifz-libiconv-115.100.1/bin:/nix/store/f0100xb3jh1wz822ngh721h898nqpwj7-coreutils-9.11/bin:/nix/store/p9fdf1h73x6wwiy52vw69jxiq14i7dcn-findutils-4.11.0/bin:/nix/store/l0ww0x9n8h84hybx2m6ahg3xlqxy8858-diffutils-3.12/bin:/nix/store/mmll1s2asxgq82prfx296im2ab12vvil-gnused-4.10/bin:/nix/store/wk8gq1ixn9gk9xcrxrv0gyp0j3p2jg78-gnugrep-3.12/bin:/nix/store/gsryqy7nvjc5fw0cvq1jbr6d022smqir-gawk-5.4.1/bin:/nix/store/92ly70drj8f24zadkk8jl4ld19rvkdcg-gnutar-1.35/bin:/nix/store/lglwxrc3fbngn5k0svav92lq5hdhcq67-gzip-1.14/bin:/nix/store/ic03bq55z3awagf6zm89mgx86xhfl9wc-bzip2-1.0.8-bin/bin:/nix/store/rhw2r5z1rbp9msj03kf8i4rq1hygnm0f-gnumake-4.4.1/bin:/nix/store/9gm5a7hzhyzx979l4r3plzyq36544cyq-bash-5.3p15/bin:/nix/store/pq6r6d9zysvknnc3r9syg78cc37ysfi2-patch-2.8/bin:/nix/store/iisf3xpydzi1v8hqw4ncbp08p7cy72w9-xz-5.8.3-bin/bin:/nix/store/x5gfikjx76fzhapw9fs3x529hb683dz5-file-5.48/bin MALLOC_PERTURB_=14 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 SOURCE_PATH=/nix/build/nix-7690-2960256845/knot-resolver-5.7.8/tests/config UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 /nix/build/nix-7690-2960256845/knot-resolver-5.7.8/tests/config/../../scripts/test-config.sh -c /nix/build/nix-7690-2960256845/knot-resolver-5.7.8/build/../tests/config/test.cfg -n
  knot-resolver_5>  ✀
  knot-resolver_5> Listing only the last 100 lines from a long log.
  knot-resolver_5> [net   ] bind to '127.0.0.1@47080' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@40323' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@42920' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@40313' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@43471' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@47611' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@43253' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@43153' (TCP): Function not implemented
  knot-resolver_5> [net   ] bind to '127.0.0.1@45695' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@15782' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@27344' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@5490' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@41878' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@34159' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@61542' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@41784' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@12956' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@3608' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@7766' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@47322' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@25040' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@15529' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@14047' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@24374' (TCP): Function not implemented
  knot-resolver_5> [net   ] error opening 127.0.0.1: ...resolver_5-5.7.8/lib/knot-resolver/kres_modules/http.lua:300: assertion failed!
  knot-resolver_5> [net   ] bind to '127.0.0.1@39516' (TCP): Function not implemented
  knot-resolver_5> ...5/knot-resolver-5.7.8/modules/http/test_tls/tls.test.lua:25: unable to bind a port for HTTP module (1000 attempts)
  knot-resolver_5> stack traceback:
  knot-resolver_5>        [C]: in function 'assert'
  knot-resolver_5>        ...5/knot-resolver-5.7.8/modules/http/test_tls/tls.test.lua:25: in function 'setup_module'
  knot-resolver_5>        ...5/knot-resolver-5.7.8/modules/http/test_tls/tls.test.lua:61: in function <...5/knot-resolver-5.7.8/modules/http/test_tls/tls.test.lua:60>
  knot-resolver_5>        [C]: in function 'xpcall'
  knot-resolver_5>        ...60256845/knot-resolver-5.7.8/tests/config/test_utils.lua:5: in function 'runtest'
  knot-resolver_5>        ...56845/knot-resolver-5.7.8/build/../tests/config/test.cfg:42: in function <...56845/knot-resolver-5.7.8/build/../tests/config/test.cfg:35>
  knot-resolver_5> 
  knot-resolver_5> 
  knot-resolver_5> 14/35 postinstall+config - knot-resolver:config.nsid                       OK              0.12s
  knot-resolver_5> 15/35 postinstall+config - knot-resolver:config.policy                     OK              0.15s
  knot-resolver_5> 16/35 postinstall+config - knot-resolver:config.policy.slice               SKIP            0.10s   exit status 77
  knot-resolver_5> 17/35 postinstall+config - knot-resolver:config.prefill                    OK              1.34s
  knot-resolver_5> 18/35 postinstall+config - knot-resolver:config.basic                      OK              0.15s
  knot-resolver_5> 19/35 postinstall+config - knot-resolver:config.policy.rpz                 OK              0.19s
  knot-resolver_5> 20/35 postinstall+config+config_net - knot-resolver:config.net             OK              0.15s
  knot-resolver_5> 21/35 postinstall+config - knot-resolver:config.cache                      OK              0.22s
  knot-resolver_5> 22/35 postinstall+config - knot-resolver:config.http.doh                   OK              1.25s
  knot-resolver_5> 23/35 postinstall+config - knot-resolver:config.lru                        OK              0.14s
  knot-resolver_5> 24/35 postinstall+config - knot-resolver:config.tls                        OK              0.15s
  knot-resolver_5> 25/35 unit - knot-resolver:unit.array                                      OK              0.01s
  knot-resolver_5> 26/35 postinstall+config - knot-resolver:config.doh2                       OK              0.33s
  knot-resolver_5> 27/35 unit - knot-resolver:unit.lru                                        OK              0.04s
  knot-resolver_5> 28/35 unit - knot-resolver:unit.pack                                       OK              0.04s
  knot-resolver_5> 29/35 unit - knot-resolver:unit.queue                                      OK              0.04s
  knot-resolver_5> 30/35 unit - knot-resolver:unit.trie                                       OK              0.03s
  knot-resolver_5> 31/35 unit - knot-resolver:unit.module                                     OK              0.03s
  knot-resolver_5> 32/35 unit - knot-resolver:unit.rplan                                      OK              0.03s
  knot-resolver_5> 33/35 unit - knot-resolver:unit.utils                                      OK              0.02s
  knot-resolver_5> 34/35 unit - knot-resolver:unit.zonecut                                    OK              0.02s
  knot-resolver_5> 35/35 postinstall+config - knot-resolver:config.worker                     OK              0.50s
  knot-resolver_5> 
  knot-resolver_5> Summary of Failures:
  knot-resolver_5> 
  knot-resolver_5> 12/35 postinstall+config - knot-resolver:config.daf_http           FAIL            0.34s   exit status 1
  knot-resolver_5> 13/35 postinstall+config+skip_asan - knot-resolver:config.http.tls FAIL            0.26s   exit status 2
  knot-resolver_5> 
  knot-resolver_5> Ok:                31
  knot-resolver_5> Fail:              2
  knot-resolver_5> Skipped:           2
  knot-resolver_5> 
  knot-resolver_5> Full log written to /nix/build/nix-7690-2960256845/knot-resolver-5.7.8/build/meson-logs/testlog.txt
  error: Cannot build '/nix/store/5597jrv585d54h9v7psxzhnilcyqb1ij-knot-resolver_5-5.7.8.drv'.
```
