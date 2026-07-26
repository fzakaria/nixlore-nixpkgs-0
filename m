From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.dhall: fix build with http-client-tls 0.4
Date: Sun, 26 Jul 2026 10:33:55 +0000
Message-ID: <545900.c5083099581@nixpkgs.nixlore.dev>
In-Reply-To: <545900@nixpkgs.nixlore.dev>
References: <545900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545900#issuecomment-5083099581
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545900`
Commit: `6046acb7289f370990f65fa97ee5ce797e9b4873`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- cachix
- devenv
- dhall-docs
- dhall-nixpkgs
- haskellPackages.cachix
- haskellPackages.cpkg
- haskellPackages.dhall-docs
- haskellPackages.dhall-nixpkgs
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- haskellPackages.jot
- haskellPackages.okf-core
- haskellPackages.seihou-core
- haskellPackages.seihou-okf-extension
- haskellPackages.spago-legacy
- haskellPackages.taffybar
- haskellPackages.webdriver-precore
- hci
- hercules-ci-agent
- omnix
- spago-legacy
- taffybar
- tests.dhall.generateDhallDirectoryPackage

  :white_check_mark: 27 packages built:

- dhall
- dhall-bash
- dhall-json
- dhall-lsp-server
- dhall-nix
- dhall-yaml
- dhallPackages.Prelude
- dhallPackages.dhall-cloudformation
- dhallPackages.dhall-grafana
- dhallPackages.dhall-kubernetes
- haskellPackages.dhall
- haskellPackages.dhall-bash
- haskellPackages.dhall-json
- haskellPackages.dhall-lsp-server
- haskellPackages.dhall-nix
- haskellPackages.dhall-openapi
- haskellPackages.dhall-toml
- haskellPackages.dhall-yaml
- haskellPackages.flag-dhall-instance
- haskellPackages.grafdhall
- haskellPackages.mighttpd2
- haskellPackages.path-dhall-instance
- haskellPackages.settei-dhall
- haskellPackages.settei-formats
- haskellPackages.verbosity
- haskellPackages.version-natural-dhall-instance
- tests.dhall.buildDhallUrl

---

Error logs: `x86_64-linux`

haskellPackages.okf-core
<pre>PASS walkBundle discovers nested concept IDs
PASS parseLog/serializeLog round-trips a canonical log
PASS validateLog flags a non-ISO date heading
PASS validateLog flags an empty date group
PASS validateLog flags out-of-order days
PASS walkLogs discovers nested log.md files
PASS logStaleness flags a concept newer than its nearest log
PASS logStaleness prefers the deepest enclosing log
PASS appendLogEntry inserts newest-first and prepends within a day
PASS generateIndex groups documents by frontmatter type
PASS extractLinks resolves relative and absolute bundle links
PASS extractLinks ignores external markdown URLs
PASS buildGraph includes only edges to existing concepts
PASS writeBundleIndexes is deterministic
okf-core-test: Uncaught exception ghc-internal:GHC.Internal.IO.Exception.IOException:

user error (fixture not found: valid-bundle)
Test suite okf-core-test: FAIL
Test suite logged to: dist/test/okf-core-0.1.2.0-okf-core-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.seihou-core
<pre>      skips optional variable when user presses Enter:                                             OK
      shows Optional configuration separator for optional-only modules:                            OK
      does not show optional prompts in non-interactive mode:                                      OK
      respects when condition on optional prompts:                                                 OK
      does not prompt for optional variables already resolved via config:                          OK
      flows prompted value from first module to second via exports:                                OK
  Seihou.Interaction.Confirm
    confirmDefaults
      does nothing when the flag activates but no variables have default sources:                  OK
      prompts for FromDefault variables and accepts Enter as keeping the default:                  OK
      replaces the value and marks source as FromPrompt when user types a new value:               OK
      retries on invalid input and keeps the default on final failure:                             OK
      prompts for FromParent variables:                                                            OK
      is a no-op in non-interactive mode:                                                          OK
      uses authored Prompt text when available:                                                    OK

63 out of 1023 tests failed (0.41s)
Test suite seihou-core-test: FAIL
Test suite logged to: dist/test/seihou-core-0.5.0.0-seihou-core-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.taffybar
<pre>-dirs=/nix/store/5aaj50lfsqqxsxq6ziqab4fqmi5n57dq-nghttp2-1.69.0-lib/lib --extra-include-dirs=/nix/store/6lzjfzzi5yz15xfi8qw4l75hyk0ybg0i-nghttp3-1.16.0-dev/include --extra-lib-dirs=/nix/store/6lzjfzzi5yz15xfi8qw4l75hyk0ybg0i-nghttp3-1.16.0-dev/lib --extra-lib-dirs=/nix/store/wslzfbf8ib0snpzj4b6157q9bn4vmx9x-nghttp3-1.16.0/lib --extra-include-dirs=/nix/store/7xiij6c9b1vnnlr8n3nrzjmvh7ka43vl-ngtcp2-1.23.0-dev/include --extra-lib-dirs=/nix/store/7xiij6c9b1vnnlr8n3nrzjmvh7ka43vl-ngtcp2-1.23.0-dev/lib --extra-lib-dirs=/nix/store/cd2wkdkxrgrg9978yx864vx5kbw77mxr-ngtcp2-1.23.0/lib --extra-include-dirs=/nix/store/qhq8j45j0yf8kmy7vgfmlvj5k0xvv4hv-libidn2-2.3.8-dev/include --extra-lib-dirs=/nix/store/qhq8j45j0yf8kmy7vgfmlvj5k0xvv4hv-libidn2-2.3.8-dev/lib --extra-lib-dirs=/nix/store/1zpz45w7k0i1j6b4m2z1cc12kbnv1m6y-libidn2-2.3.8/lib --extra-include-dirs=/nix/store/k9q19261pwac4sj8dhn8fqbvngklz14m-libpsl-0.21.5-dev/include --extra-lib-dirs=/nix/store/k9q19261pwac4sj8dhn8fqbvngklz14m-libpsl-0.21.5-dev/lib --extra-lib-dirs=/nix/store/vi8i5ldnnnna93pd7zpypgzwym86bnn2-libpsl-0.21.5/lib --extra-include-dirs=/nix/store/y05yfzkphcnxnc10pqk50728893n385m-libssh2-1.11.1-dev/include --extra-lib-dirs=/nix/store/y05yfzkphcnxnc10pqk50728893n385m-libssh2-1.11.1-dev/lib --extra-lib-dirs=/nix/store/lqmq1zh4zmznf89d2vaymi8xwl6kxb1w-libssh2-1.11.1/lib --extra-lib-dirs=/nix/store/sfcwbxpkp0l1r1xvv1s57a5bmv3m53zr-curl-8.21.0/lib --extra-include-dirs=/nix/store/67znwxvafjp7xlrxrq7f381wgrn8gbry-lz4-1.10.0-dev/include --extra-lib-dirs=/nix/store/67znwxvafjp7xlrxrq7f381wgrn8gbry-lz4-1.10.0-dev/lib --extra-lib-dirs=/nix/store/ad6j621lw2lm194vq2wnfp75j2n0czv3-lz4-1.10.0-lib/lib --extra-include-dirs=/nix/store/2240lxg9m49knhl3xlhnfjbfg1zqcg1s-elfutils-0.195-dev/include --extra-lib-dirs=/nix/store/2240lxg9m49knhl3xlhnfjbfg1zqcg1s-elfutils-0.195-dev/lib --extra-lib-dirs=/nix/store/b9g8jp65n9whw1yf0w05fgpiljnd3gg5-elfutils-0.195/lib --extra-include-dirs=/nix/store/47cv461c4n31h09mjmplb8j8cw4wddjc-cryptsetup-2.8.6-dev/include --extra-lib-dirs=/nix/store/47cv461c4n31h09mjmplb8j8cw4wddjc-cryptsetup-2.8.6-dev/lib --extra-include-dirs=/nix/store/bdbvnk9w2c3pqcy169k7vp0x63b4m2xq-lvm2-2.03.41-dev/include --extra-lib-dirs=/nix/store/bdbvnk9w2c3pqcy169k7vp0x63b4m2xq-lvm2-2.03.41-dev/lib --extra-lib-dirs=/nix/store/8mzx1d69y2naqln9frdhjsxh9qxiqb0z-lvm2-2.03.41-lib/lib --extra-include-dirs=/nix/store/h83fxwjj650ilq3nlyd2l3cx12y17fj6-json-c-0.18-dev/include --extra-lib-dirs=/nix/store/h83fxwjj650ilq3nlyd2l3cx12y17fj6-json-c-0.18-dev/lib --extra-lib-dirs=/nix/store/791jmm35h4pvp8qh3i68kxajs8kdx5yh-json-c-0.18/lib --extra-include-dirs=/nix/store/crmsyq7nzpbjgj75bzdfdymmybjm4gy8-popt-1.19-dev/include --extra-lib-dirs=/nix/store/crmsyq7nzpbjgj75bzdfdymmybjm4gy8-popt-1.19-dev/lib --extra-lib-dirs=/nix/store/pd9wyr9gxvnlfcazz4g9dlr3cc1fp009-popt-1.19/lib --extra-include-dirs=/nix/store/grd5cl87552hjkcwajh1z9m7jl826y1w-libargon2-20190702-dev/include --extra-lib-dirs=/nix/store/grd5cl87552hjkcwajh1z9m7jl826y1w-libargon2-20190702-dev/lib --extra-lib-dirs=/nix/store/2rsrlzylc3zxafs4f9afadgmy9rbmykj-libargon2-20190702/lib --extra-lib-dirs=/nix/store/p6wh7462iimlp6fr5p37jmx028p0c3ag-cryptsetup-2.8.6/lib --extra-lib-dirs=/nix/store/3k3qfzshql7jbm2lcms0ar4mqls0givw-kexec-tools-2.0.32/lib --extra-include-dirs=/nix/store/wcjf0z2g6crhmwsinf33m8gq7p4k82q5-kmod-31-dev/include --extra-lib-dirs=/nix/store/wcjf0z2g6crhmwsinf33m8gq7p4k82q5-kmod-31-dev/lib --extra-lib-dirs=/nix/store/w4gyzdr00alzfvs8zf47brfswnnq2ah6-kmod-31-lib/lib --extra-include-dirs=/nix/store/0cxpqaixf7lcnrpnxan66as4r9qydp8c-libseccomp-2.6.1-dev/include --extra-lib-dirs=/nix/store/0cxpqaixf7lcnrpnxan66as4r9qydp8c-libseccomp-2.6.1-dev/lib --extra-lib-dirs=/nix/store/z470g0iyxpc38w829la3x931lc4aay1y-libseccomp-2.6.1-lib/lib --extra-include-dirs=/nix/store/qpvnannhp4mi4gglmpjqclc17x9c0pq3-linux-pam-1.7.2/include --extra-lib-dirs=/nix/store/qpvnannhp4mi4gglmpjqclc17x9c0pq3-linux-pam-1.7.2/lib --extra-include-dirs=/nix/store/8scpgkdjjqa198ycx8k3hhqgb5s9h0nk-pcre2-10.47-dev/include --extra-lib-dirs=/nix/store/8scpgkdjjqa198ycx8k3hhqgb5s9h0nk-pcre2-10.47-dev/lib --extra-lib-dirs=/nix/store/zva95q4jh61f9i0cflab5d16wlck9ch5-pcre2-10.47/lib --extra-include-dirs=/nix/store/klh3y8bxay7g4xsj19rrz2x5gxy3rmgb-libmicrohttpd-1.0.5-dev/include --extra-lib-dirs=/nix/store/klh3y8bxay7g4xsj19rrz2x5gxy3rmgb-libmicrohttpd-1.0.5-dev/lib --extra-lib-dirs=/nix/store/bm8af5076670zdfnjah4v5nwhbv8c4d7-libmicrohttpd-1.0.5/lib --extra-include-dirs=/nix/store/90j6gvan95kabw7cqxim5mf5f72jwna7-gnutls-3.8.13-dev/include --extra-lib-dirs=/nix/store/90j6gvan95kabw7cqxim5mf5f72jwna7-gnutls-3.8.13-dev/lib --extra-include-dirs=/nix/store/zn398h3cfnj663r345sxk14245qk5r9z-nettle-3.10.2-dev/include --extra-lib-dirs=/nix/store/zn398h3cfnj663r345sxk14245qk5r9z-nettle-3.10.2-dev/lib --extra-lib-dirs=/nix/store/8fs6rzlibvp5d84lqpw6jhk6kfxx99hh-nettle-3.10.2/lib --extra-lib-dirs=/nix/store/xx6z7gp9nj379z3p28rpwcjniqln74ps-gnutls-3.8.13/lib --extra-include-dirs=/nix/store/0a7ch35fvkcm9zzq48hq5ly6knc7fzpx-p11-kit-0.26.2-dev/include --extra-lib-dirs=/nix/store/0a7ch35fvkcm9zzq48hq5ly6knc7fzpx-p11-kit-0.26.2-dev/lib --extra-lib-dirs=/nix/store/g0b68vfw552xi8rsvw94hkqgij5kjgzf-p11-kit-0.26.2/lib --extra-include-dirs=/nix/store/in27bdh23y8z8xfyfvkjgv3ay1xbfqzs-libfido2-1.17.0-dev/include --extra-lib-dirs=/nix/store/in27bdh23y8z8xfyfvkjgv3ay1xbfqzs-libfido2-1.17.0-dev/lib --extra-lib-dirs=/nix/store/ynaxfzmjrz9z7f1868n17rkqs371h6rn-libfido2-1.17.0/lib --extra-include-dirs=/nix/store/xgwiv3a1jcv5jll72lr2azq8gdqf45if-libbpf-1.7.0/include --extra-lib-dirs=/nix/store/xgwiv3a1jcv5jll72lr2azq8gdqf45if-libbpf-1.7.0/lib --extra-include-dirs=/nix/store/vibqsrhm6cp9wz186djlq8fg4lxnppj4-tpm2-tss-4.1.3-dev/include --extra-lib-dirs=/nix/store/vibqsrhm6cp9wz186djlq8fg4lxnppj4-tpm2-tss-4.1.3-dev/lib --extra-lib-dirs=/nix/store/8ny6gx7z71dh0c0bglvq1m4241q5zvxg-tpm2-tss-4.1.3/lib --extra-include-dirs=/nix/store/ph59w1v72nv9n1fdj4kb5ndcyk14fmkw-libpwquality-1.4.5-dev/include --extra-lib-dirs=/nix/store/ph59w1v72nv9n1fdj4kb5ndcyk14fmkw-libpwquality-1.4.5-dev/lib --extra-lib-dirs=/nix/store/1689nzb4canyk3cdqhin62zc6g5ih8wg-libpwquality-1.4.5-lib/lib --extra-include-dirs=/nix/store/8psx4lrc8724b1snh3z499qzvla6vvsx-qrencode-4.1.1-dev/include --extra-lib-dirs=/nix/store/8psx4lrc8724b1snh3z499qzvla6vvsx-qrencode-4.1.1-dev/lib --extra-lib-dirs=/nix/store/nrqvr3x5zp26n21ymzh3w907xw72zlgq-qrencode-4.1.1/lib --extra-include-dirs=/nix/store/xffj01ynlpr6799b6inbwkdxr7gsq937-libarchive-3.8.8-dev/include --extra-lib-dirs=/nix/store/xffj01ynlpr6799b6inbwkdxr7gsq937-libarchive-3.8.8-dev/lib --extra-include-dirs=/nix/store/g1bj4cyj7j8q5g321609l9al2rcbqynf-attr-2.6.0-dev/include --extra-lib-dirs=/nix/store/g1bj4cyj7j8q5g321609l9al2rcbqynf-attr-2.6.0-dev/lib --extra-lib-dirs=/nix/store/9wpg7kb02bg1jshj0rm3wp3d77fi4krj-attr-2.6.0/lib --extra-lib-dirs=/nix/store/n5hsakgs8pari6bak9x6v4wbizrcckx6-libarchive-3.8.8-lib/lib --extra-lib-dirs=/nix/store/p10v0r4my8vlajf3c1scm0czip9cwx3p-xkeyboard-config-2.48/lib --extra-include-dirs=/nix/store/3hl26bndb4a2kim274ahqs7zysrqlfya-libxml2-2.15.3-dev/include --extra-lib-dirs=/nix/store/3hl26bndb4a2kim274ahqs7zysrqlfya-libxml2-2.15.3-dev/lib --extra-lib-dirs=/nix/store/zz54khrv200gphr59xncx9zwa1yl80wh-libxml2-2.15.3/lib --extra-include-dirs=/nix/store/f82py3qn6s6c6zxrjfrp8b8f629x0x5h-sqlite-3.53.3-dev/include --extra-lib-dirs=/nix/store/f82py3qn6s6c6zxrjfrp8b8f629x0x5h-sqlite-3.53.3-dev/lib --extra-lib-dirs=/nix/store/5vsi9mzjw741bqzg23vhzhln98z4p6m9-sqlite-3.53.3/lib --extra-include-dirs=/nix/store/dmqm0zfnjgr80knam6pcdlq2cka02xv8-icu4c-78.3-dev/include --extra-lib-dirs=/nix/store/dmqm0zfnjgr80knam6pcdlq2cka02xv8-icu4c-78.3-dev/lib --extra-lib-dirs=/nix/store/25q1byw51v076fk0cbx1f85dlsf946wy-icu4c-78.3/lib --extra-include-dirs=/nix/store/b7rppg21wpp6cg6dyhfbny6vrjc4654r-libsoup-3.6.6-dev/include --extra-lib-dirs=/nix/store/b7rppg21wpp6cg6dyhfbny6vrjc4654r-libsoup-3.6.6-dev/lib --extra-lib-dirs=/nix/store/lz4h0mn2hf01x58yg7g2wsj9ax2xq365-libsoup-3.6.6/lib --extra-include-dirs=/nix/store/g1jszsa84nqyv8cnkxb88xmx1v1mrsa0-json-glib-1.10.8-dev/include --extra-lib-dirs=/nix/store/g1jszsa84nqyv8cnkxb88xmx1v1mrsa0-json-glib-1.10.8-dev/lib --extra-lib-dirs=/nix/store/f872dp19qb48413fn0vr3y93yxhd8ffz-json-glib-1.10.8/lib --extra-include-dirs=/nix/store/kgv72cwqzv6izr2iwcijg81lsma0jvsg-avahi-0.8-dev/include --extra-lib-dirs=/nix/store/kgv72cwqzv6izr2iwcijg81lsma0jvsg-avahi-0.8-dev/lib --extra-lib-dirs=/nix/store/8cgicq6p0wzaaqkv463q9xnbqp29qd8c-avahi-0.8/lib --extra-include-dirs=/nix/store/zsski3yxz9bpxadxf8ha969qknphdyfv-libstemmer-2.2.0/include --extra-lib-dirs=/nix/store/zsski3yxz9bpxadxf8ha969qknphdyfv-libstemmer-2.2.0/lib --extra-include-dirs=/nix/store/sn84f2wa25q1f0qvq2c1x5sbr6gp8qgy-libxtst-1.2.5/include --extra-lib-dirs=/nix/store/sn84f2wa25q1f0qvq2c1x5sbr6gp8qgy-libxtst-1.2.5/lib --extra-include-dirs=/nix/store/0w4b04fz6hghav0gcmvvq9gizlgp3jzy-systemd-minimal-libs-261-dev/include --extra-lib-dirs=/nix/store/0w4b04fz6hghav0gcmvvq9gizlgp3jzy-systemd-minimal-libs-261-dev/lib --extra-lib-dirs=/nix/store/bz0iyqml02szkbk1h2a37wl4nbl6irm1-systemd-minimal-libs-261/lib --extra-include-dirs=/nix/store/llrcrhh12vf4zhw40i1h1yfik3m9nmkv-lzo-2.10-dev/include --extra-lib-dirs=/nix/store/llrcrhh12vf4zhw40i1h1yfik3m9nmkv-lzo-2.10-dev/lib --extra-lib-dirs=/nix/store/hgg4h2lv29836s8q1wgf4vc6gd0wrdxm-lzo-2.10/lib --extra-include-dirs=/nix/store/h3vmqdlsw0ghqwdl6194w8fgs923s54z-libsysprof-capture-50.0/include --extra-lib-dirs=/nix/store/h3vmqdlsw0ghqwdl6194w8fgs923s54z-libsysprof-capture-50.0/lib --extra-include-dirs=/nix/store/f49m5fpswmw65qk15bpdg0nakn7ly4n1-bash-interactive-5.3p15-dev/include --extra-lib-dirs=/nix/store/f49m5fpswmw65qk15bpdg0nakn7ly4n1-bash-interactive-5.3p15-dev/lib --extra-lib-dirs=/nix/store/dddwfz7nph37q3cjky9lhpy9kb90rrrx-bash-interactive-5.3p15/lib --extra-include-dirs=/nix/store/ynqj07kw7bq9yy6ikh31vab81skpixfg-libsystemtap-5.3/include --extra-include-dirs=/nix/store/0yccdjq0qhdsd1c0icspgw48df2syz92-libselinux-3.10-dev/include --extra-lib-dirs=/nix/store/0yccdjq0qhdsd1c0icspgw48df2syz92-libselinux-3.10-dev/lib --extra-lib-dirs=/nix/store/dhi52rn93kvkjf08qkikwhlgzn32qh1s-libselinux-3.10/lib --extra-include-dirs=/nix/store/facc3dzxys5hhy4pnjk3p4rmgs00r576-xtrans-1.6.0/include --extra-include-dirs=/nix/store/l322bzpb9gmcmwsajrcpl9j4saipfs13-libthai-0.1.30-dev/include --extra-lib-dirs=/nix/store/l322bzpb9gmcmwsajrcpl9j4saipfs13-libthai-0.1.30-dev/lib --extra-lib-dirs=/nix/store/ac68y3lngjyjl120jgigcqr11ckvms5s-libthai-0.1.30/lib --extra-include-dirs=/nix/store/gaya0fnhh8bplw7fjd55l08cvcv16xlk-libusb-1.0.30-dev/include --extra-lib-dirs=/nix/store/gaya0fnhh8bplw7fjd55l08cvcv16xlk-libusb-1.0.30-dev/lib --extra-lib-dirs=/nix/store/98pxkxfggdi0lq5nxz8skvyq5ab60ilp-libusb-1.0.30/lib --extra-include-dirs=/nix/store/xvsi42jn605pkrfr9s5hzm96rqvbiy0l-libpaper-2.2.8/include --extra-lib-dirs=/nix/store/xvsi42jn605pkrfr9s5hzm96rqvbiy0l-libpaper-2.2.8/lib --extra-include-dirs=/nix/store/h5yq68lzp2dfh9j736s5s6iw3zacjg9i-libcap-ng-0.9.3-dev/include --extra-lib-dirs=/nix/store/h5yq68lzp2dfh9j736s5s6iw3zacjg9i-libcap-ng-0.9.3-dev/lib --extra-lib-dirs=/nix/store/zjrxy3dqbypx3lv9f6psawaginvycjk3-libcap-ng-0.9.3/lib --extra-include-dirs=/nix/store/q2aa2qndf5905bxpl6b1ijw3dh66ks6i-libgpg-error-1.61-dev/include --extra-lib-dirs=/nix/store/q2aa2qndf5905bxpl6b1ijw3dh66ks6i-libgpg-error-1.61-dev/lib --extra-lib-dirs=/nix/store/zszbczcf78xwjf53jmrmg6d5dmqna0dz-libgpg-error-1.61/lib --extra-lib-dirs=/nix/store/4hbz5lyqjg08fk6rk67dfbky4y3nwhhg-perl-5.42.0/lib --extra-include-dirs=/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/include --extra-lib-dirs=/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib --extra-include-dirs=/nix/store/v93qcw0r7jpi3w677agbj0vbnkjkbvr4-dejagnu-1.6.3/include --extra-include-dirs=/nix/store/328k5bgfdvpwvpva5b0k69q91gf9m39c-bash-5.3p15-dev/include --extra-lib-dirs=/nix/store/328k5bgfdvpwvpva5b0k69q91gf9m39c-bash-5.3p15-dev/lib --extra-lib-dirs=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/lib --extra-lib-dirs=/nix/store/sn3fld25h53bdir3nasl1hgg7lci9avg-gtk-doc-1.36.1/lib --extra-include-dirs=/nix/store/xlqb7lldj03w4jjircfbsqzxms76byyl-db-4.8.30-dev/include --extra-lib-dirs=/nix/store/dj0dag0qjaak2xl9sbs5lpxfhhpgjj3m-db-4.8.30/lib --extra-include-dirs=/nix/store/l6r5l3b901wwrg5rw6agnjnp7lvibiv4-libtasn1-4.21.0-dev/include --extra-lib-dirs=/nix/store/l6r5l3b901wwrg5rw6agnjnp7lvibiv4-libtasn1-4.21.0-dev/lib --extra-lib-dirs=/nix/store/8xbpn4hy0d9lzc8d7rxhlz3fnak56sb5-libtasn1-4.21.0/lib --extra-include-dirs=/nix/store/2j6yd5kq3lb226xkg9n05xk7a89ps4ip-libunistring-1.4.2-dev/include --extra-lib-dirs=/nix/store/47wlgfansg09j38cg44dh7rfh0smq8ym-libunistring-1.4.2/lib --extra-include-dirs=/nix/store/9g3l1j2clg1p40k8y6hwc29w383af1kl-unbound-1.25.1/include --extra-lib-dirs=/nix/store/9g3l1j2clg1p40k8y6hwc29w383af1kl-unbound-1.25.1/lib --extra-lib-dirs=/nix/store/4z94jgpffyxygw6frsn28qlmmmszglr6-unbound-1.25.1-lib/lib --extra-include-dirs=/nix/store/bq7amyw2achz0zrx1j9jr5pzgrgwzf1s-libcbor-0.14.0-dev/include --extra-lib-dirs=/nix/store/bq7amyw2achz0zrx1j9jr5pzgrgwzf1s-libcbor-0.14.0-dev/lib --extra-lib-dirs=/nix/store/lmy1k2y6q4mvy9ffc24rd69xpqanzwdl-libcbor-0.14.0/lib --extra-include-dirs=/nix/store/ibj0k51ls558ismw7p4gib1j80s06snp-pcsclite-2.4.1-dev/include --extra-lib-dirs=/nix/store/ibj0k51ls558ismw7p4gib1j80s06snp-pcsclite-2.4.1-dev/lib --extra-lib-dirs=/nix/store/g275lfal36azifnnq798gxcxpi18mcan-pcsclite-2.4.1-lib/lib --extra-lib-dirs=/nix/store/h9i92m6wvm58r9gm9gcb9wb66zdy6wpi-pcsclite-2.4.1/lib --extra-include-dirs=/nix/store/0x6i34iv66xyab573mrsmwlrnmpbdnlz-uthash-2.4.0/include --extra-include-dirs=/nix/store/ff3jdlpxa9b2b6ykf6vkl0y9dcvk9irj-libtpms-0.10.2-unstable-2026-05-06-dev/include --extra-lib-dirs=/nix/store/ff3jdlpxa9b2b6ykf6vkl0y9dcvk9irj-libtpms-0.10.2-unstable-2026-05-06-dev/lib --extra-lib-dirs=/nix/store/hbhx92yx13h4p7l70a8jmp6d49wvpnbp-libtpms-0.10.2-unstable-2026-05-06/lib --extra-include-dirs=/nix/store/yf9qhccgkcv7d4l870vxmd8yx2g4bg7n-cmocka-2.0.2/include --extra-lib-dirs=/nix/store/yf9qhccgkcv7d4l870vxmd8yx2g4bg7n-cmocka-2.0.2/lib --extra-include-dirs=/nix/store/5jx1awjj35fk1y8j5m3j9y7v398ryqsk-cracklib-2.10.3-dev/include --extra-lib-dirs=/nix/store/bq6axxj39xbsy9g6r6x5j627ls7r5z2n-cracklib-2.10.3/lib --extra-lib-dirs=/nix/store/w9xvwg3whh9i6rzka7rgk91i2sqivf1d-libpthread-stubs-0.5/lib --extra-include-dirs=/nix/store/yfi4pgm70d5b6j4g2x4c57bdv218gfwl-libxdmcp-1.1.5-dev/include --extra-lib-dirs=/nix/store/yfi4pgm70d5b6j4g2x4c57bdv218gfwl-libxdmcp-1.1.5-dev/lib --extra-lib-dirs=/nix/store/pmy7n06wjf15a7snxdzvzscqxw2xm2dd-libxdmcp-1.1.5/lib --extra-lib-dirs=/nix/store/ncxawzycd8l8j5ywamxz158wpgycq3b2-xcb-proto-1.17.0/lib --extra-include-dirs=/nix/store/fm3a90yzam1aiz7qwff74p1bc307r9kx-libdaemon-0.14-dev/include --extra-lib-dirs=/nix/store/fm3a90yzam1aiz7qwff74p1bc307r9kx-libdaemon-0.14-dev/lib --extra-lib-dirs=/nix/store/53r0h7k7bw9h1khwwidgh6xmcz3msdyc-libdaemon-0.14/lib --extra-include-dirs=/nix/store/63y7c7rvlk7g0w6lrirzzbcpw8kbxs3j-libevent-2.1.13-dev/include --extra-lib-dirs=/nix/store/63y7c7rvlk7g0w6lrirzzbcpw8kbxs3j-libevent-2.1.13-dev/lib --extra-lib-dirs=/nix/store/bgmmw8fqs7w2gfzp8wc72cnjmsz5280j-libevent-2.1.13/lib --extra-lib-dirs=/nix/store/vaippdax8n0qijghi465gq5nmiw1f0zc-libevent-2.1.13-openssl/lib --extra-include-dirs=/nix/store/z1b7vzf9rp3yj0jrhxk08pszhcc9mcai-systemd-minimal-261-dev/include --extra-lib-dirs=/nix/store/z1b7vzf9rp3yj0jrhxk08pszhcc9mcai-systemd-minimal-261-dev/lib --extra-lib-dirs=/nix/store/535xygr4lz0g8322k3y51jnb9jlvi16k-systemd-minimal-261/lib --extra-include-dirs=/nix/store/afxrmz74pbf5r5avz5r0iiirbxdlw19a-readline-8.3p3-dev/include --extra-lib-dirs=/nix/store/afxrmz74pbf5r5avz5r0iiirbxdlw19a-readline-8.3p3-dev/lib --extra-include-dirs=/nix/store/dnl5mmjl09mwigf7ivnnang1khfmbvmp-ncurses-6.6-dev/include --extra-lib-dirs=/nix/store/dnl5mmjl09mwigf7ivnnang1khfmbvmp-ncurses-6.6-dev/lib --extra-lib-dirs=/nix/store/2y6fj2my9gaai48mv9mgycp9wmb0kv8a-ncurses-6.6/lib --extra-lib-dirs=/nix/store/d1mw1wmv37v4qp5661x4vb4rvhmaf6vx-readline-8.3p3/lib --extra-include-dirs=/nix/store/6dpizba3abfms8fnssa3nq44cqad6wpn-libsepol-3.11-dev/include --extra-lib-dirs=/nix/store/6dpizba3abfms8fnssa3nq44cqad6wpn-libsepol-3.11-dev/lib --extra-lib-dirs=/nix/store/cnc1wrqxhm3rani5vwpmjv70mq3c4zvc-libsepol-3.11/lib --extra-include-dirs=/nix/store/xkdil0dp3qp62bdxr08fjwkndkjisz3h-libdatrie-2019-12-20-dev/include --extra-lib-dirs=/nix/store/xkdil0dp3qp62bdxr08fjwkndkjisz3h-libdatrie-2019-12-20-dev/lib --extra-lib-dirs=/nix/store/7p1v2j0sfn26yvqmd3r11fzxyvbs4vrc-libdatrie-2019-12-20-lib/lib --extra-include-dirs=/nix/store/zpz5ckmh064cynfn6pjhrm05kgdnadc8-mpdecimal-4.0.1-dev/include --extra-lib-dirs=/nix/store/zpz5ckmh064cynfn6pjhrm05kgdnadc8-mpdecimal-4.0.1-dev/lib --extra-lib-dirs=/nix/store/6irlbfnw16as5fqfvmsqs401kmrcsg24-mpdecimal-4.0.1-cxx/lib --extra-lib-dirs=/nix/store/ypl4liis0f9lskaxdgydzg9bfs9f3702-mpdecimal-4.0.1/lib --extra-include-dirs=/nix/store/l18w5nfipcaybn8qa2r6q5v55mhb8hlw-bluez-headers-5.86/include --extra-include-dirs=/nix/store/zz9315zpz1n086in5i5mb7sh1sq02lbn-tzdata-2026b-dev/include --extra-lib-dirs=/nix/store/zz9315zpz1n086in5i5mb7sh1sq02lbn-tzdata-2026b-dev/lib --extra-include-dirs=/nix/store/pk8s3lsigagb51sfrwg41sn5swa0qs4c-gdbm-1.26-dev/include --extra-lib-dirs=/nix/store/k494i43aglzi7f4y4hiqmpii5755ibsq-gdbm-1.26-lib/lib --extra-include-dirs=/nix/store/qvzvr1r8lqmvib8hphq7w4ywq0f6xvfb-expect-5.45.4-dev/include --extra-include-dirs=/nix/store/rfpv6nj53j58lf9z239svbsn7a5zs223-tcl-8.6.16/include --extra-lib-dirs=/nix/store/rfpv6nj53j58lf9z239svbsn7a5zs223-tcl-8.6.16/lib --extra-lib-dirs=/nix/store/qggj3xi2b172dv9xbkv62wb8jpxnhywh-expect-5.45.4/lib --extra-include-dirs=/nix/store/n5zg9fz23cpka2x8s2s1xbvls332jd7d-keyutils-1.6.3-dev/include --extra-lib-dirs=/nix/store/n5zg9fz23cpka2x8s2s1xbvls332jd7d-keyutils-1.6.3-dev/lib --extra-lib-dirs=/nix/store/51mrfbygzbkpd45kq3q0qvqa5j205vp5-keyutils-1.6.3-lib/lib --extra-include-dirs=/nix/store/nc1xpvlk30a4r2dj5573jc998xmnc71r-libedit-20260508-3.1-dev/include --extra-lib-dirs=/nix/store/nc1xpvlk30a4r2dj5573jc998xmnc71r-libedit-20260508-3.1-dev/lib --extra-lib-dirs=/nix/store/8rxdmxdhaglff66rdqq2rsfv4xs87zlj-libedit-20260508-3.1/lib --extra-include-dirs=/nix/store/gg3m3hc3lgb9sf6wyf8zj9b9yjpn7xs0-c-ares-1.34.8-dev/include --extra-lib-dirs=/nix/store/gg3m3hc3lgb9sf6wyf8zj9b9yjpn7xs0-c-ares-1.34.8-dev/lib --extra-lib-dirs=/nix/store/3npsgs0d71wqn51czzbxc19bj1xsm8gv-c-ares-1.34.8/lib --extra-include-dirs=/nix/store/03dld0nv8r2m3wpcyp26n8qpxhn6cqry-libev-4.33/include --extra-lib-dirs=/nix/store/03dld0nv8r2m3wpcyp26n8qpxhn6cqry-libev-4.33/lib --extra-include-dirs=/nix/store/scr9n71hgfkgmhv11ljszx2h3smfds0d-libxslt-1.1.45-dev/include --extra-lib-dirs=/nix/store/scr9n71hgfkgmhv11ljszx2h3smfds0d-libxslt-1.1.45-dev/lib --extra-lib-dirs=/nix/store/c8mbh938wnszi7qs27wrn9z0fra9flcr-libxslt-1.1.45/lib --extra-include-dirs=/nix/store/84kgpnfbcxfl74bxhhypd1pm5bhqil8r-libaio-0.3.113/include --extra-lib-dirs=/nix/store/84kgpnfbcxfl74bxhhypd1pm5bhqil8r-libaio-0.3.113/lib --extra-lib-dirs=/nix/store/1j8cch7q0zhi5kfjbkgsny7bfiv4flnq-python3.14-pygments-2.20.0/lib --extra-lib-dirs=/nix/store/56vg3q5n834k84xcqs879f9za56r2qws-python3.14-lxml-6.1.1/lib --extra-include-dirs=/nix/store/173yb1xmrn4x30lc07vdv436rwbc2m72-giflib-6.1.3/include --extra-lib-dirs=/nix/store/173yb1xmrn4x30lc07vdv436rwbc2m72-giflib-6.1.3/lib --extra-lib-dirs=/nix/store/zda83mlxzygbmfl6vxzdmbxnsxd8s0pm-xorg-server-21.1.24/lib --extra-lib-dirs=/nix/store/7yapzd32kxxr366xb9n5ghfsyy670c3c-xterm-410/lib --extra-include-dirs=/nix/store/klkyk6wafsyq2iqldb6n7ggk936sk096-gobject-introspection-wrapped-1.86.0-dev/include --extra-lib-dirs=/nix/store/klkyk6wafsyq2iqldb6n7ggk936sk096-gobject-introspection-wrapped-1.86.0-dev/lib --extra-lib-dirs=/nix/store/rxvpi8a1my3slzlyajhks8is3969x9vm-gobject-introspection-wrapped-1.86.0/lib
Using Parsec parser
Configuring taffybar-7.1.0...
Flags chosen: deprecated-pager-hints=True
Error: [Cabal-1008]
The program &#x27;hspec-discover&#x27; version &gt;=2 &amp;&amp; &lt;3 is required but the version of /nix/store/ga848558lazjgldblxzlx1jhs5288fyr-hspec-discover-2.11.17/bin/hspec-discover could not be determined.
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:2276:21 in Cabal-3.14.2.0-3f08:Distribution.Simple.Configure
</pre>

haskellPackages.webdriver-precore
<pre>[43 of 45] Compiling BiDi.Demos.NetworkEventDemos ( test/BiDi/Demos/NetworkEventDemos.hs, dist/build/test/test-tmp/BiDi/Demos/NetworkEventDemos.o, dist/build/test/test-tmp/BiDi/Demos/NetworkEventDemos.dyn_o, interpreted )
[44 of 45] Compiling BiDi.Demos.NetworkDemos ( test/BiDi/Demos/NetworkDemos.hs, dist/build/test/test-tmp/BiDi/Demos/NetworkDemos.o, dist/build/test/test-tmp/BiDi/Demos/NetworkDemos.dyn_o, interpreted )
[45 of 45] Compiling Main             ( test/Test.hs, dist/build/test/test-tmp/Main.o, dist/build/test/test-tmp/Main.dyn_o, interpreted )
[46 of 46] Linking dist/build/test/test
buildPhase completed in 2 minutes 27 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running 1 test suites...
Test suite test: RUNNING...
test: Uncaught exception ghc-internal:GHC.Internal.Exception.ErrorCall:

Could not find &#x27;webdriver&#x27; root directory from: /build/webdriver-precore-0.2.0.2
 tests are expected to be run from the &#x27;webdriver&#x27; directory or webdriver-precore/test

HasCallStack backtrace:
  error, called at test/ConfigLoader.hs:36:7 in webdriver-precore-0.2.0.2-GJE0LBNqFXI124wcwGv11F-test:ConfigLoader

Test suite test: FAIL
Test suite logged to: dist/test/webdriver-precore-0.2.0.2-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>
