From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpdump: 0.37 -> 0.38
Date: Thu, 22 Oct 2026 05:12:10 +0000
Message-ID: <566853.c6333270576@nixpkgs.nixlore.dev>
In-Reply-To: <566853@nixpkgs.nixlore.dev>
References: <566853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566853#issuecomment-6333270576
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566853`
Commit: [`444508359fb83f0fdbb36499fe050433a2512a5e`](https://github.com/NixOS/nixpkgs/commit/444508359fb83f0fdbb36499fe050433a2512a5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/444508359fb83f0fdbb36499fe050433a2512a5e..pull/566853/head))
Merge: [`11aa74d196027496d19ab02134155d4d4af228b7`](https://github.com/NixOS/nixpkgs/commit/11aa74d196027496d19ab02134155d4d4af228b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39705215836/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwyjvicvi3i5af5nam8hq7xjzq6zl40v-equal-contents-replacevars-succeeds \
  /nix/store/5y0l1sswf4ldc6ycv5pg5qhagzg4wl5x-pgpdump-0.38 \
  /nix/store/hq3nbpp28y3nh41xm3hk8nbi546zifil-equal-contents-symlinkjoin-strip-paths \
  /nix/store/ds4q0h0cxjbfzd71s4hra38dpnds23gy-equal-contents-builddotnetmodule-sets-assemblycopyrightattribute-with-structured-attributes \
  /nix/store/p2pkn56asjszcrfyari0bi6lqrlk5nar-equal-contents-substitute-single-arg \
  /nix/store/q5a50im099a5c8bk7hyhnsih7n30gpn7-equal-contents-builddotnetmodule-uses-dotnet_root-from-environment-in-wrapper \
  /nix/store/qy94r9a6ybgx9sswav2iv3whmfqklkln-equal-contents-the-same-executable-file-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/yrjwz1l6zm7aabnvl9qhslp32fy01a2k-equal-contents-different-file-mode-bits-are-not-recognized-as-equal-in-directory \
  /nix/store/kdd6imkikd4smp0snw8sxwjzv437xyyn-testEqualContents-fileDiff \
  /nix/store/g8nvxrdalzr3w2xzr60b22710q6h1gxx-equal-contents-builddotnetmodule-produces-the-same-output-when-called-with-attrs-or-a-recursive-function \
  /nix/store/0s8vhr1z88wzzr36lhxsf2k8bm2k5bgr-equal-contents-non-existent-paths-are-not-recognized-as-equal \
  /nix/store/gn6zr8nm14r3sl6vjv7ykl1qysricl1l-equal-contents-replacevars-succeeds \
  /nix/store/2izxlb4v76dlkz4fqx5hijixfajk6147-equal-contents-different-file-mode-bits-are-not-recognized-as-equal \
  /nix/store/74i5dpahwmk2l9gzhnps45wdqgqkkxji-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/smmy55i3bf77vk7prmchm5azwf38x3x1-equal-contents-replacevars-succeeds \
  /nix/store/f17dw6bz3yv8cvhqkixzyc56mpwwngb4-equal-contents-symlinkjoin-structured-attrs \
  /nix/store/zrprbfw353x1js9x3yvdzf3zqjysvl4r-diffoscope-333-dist \
  /nix/store/b13af8idszczprqzzvly6dfq4d24mrnd-diffoscope-333-man \
  /nix/store/niycazb6s8ylim1sf4bwr42kpkzw87ac-equal-contents-substitute-single-replace \
  /nix/store/yq2p99vnkf25kvz8xz7pzrzwnr4cc3zx-equal-contents-substitutions-spaces \
  /nix/store/vhwh4vvsh22dlgjmjsncmkm52ks8gzvk-diffoscope-333-dist \
  /nix/store/3gyw930gmznlwrhqhxa5ripqmf3pvsjk-equal-contents-builddotnetmodule-sets-fallback-dotnet_root-in-wrapper \
  /nix/store/fxndzfvbprjs0q5lspagiqbq4lmv1wsn-equal-contents-substitute-string \
  /nix/store/k2vxjrdvsqf585lvhqfb53790ks77pj8-diffoscope-333-man \
  /nix/store/73750wwp9d1hv45cn5l3fqhaqh7w0vah-equal-contents-empty-file-and-directory-are-not-recognized-as-equal \
  /nix/store/xmfc367g20zgxsrk7a03dvqdp3x2i1m5-equal-contents-substitute-var \
  /nix/store/16sw9axxim0hzqrj07s1aqfvn7qsjy4z-equal-contents-the-same-directory-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/hfpdplgbjax0h9kcx4la9kl6k3hyr6nr-equal-contents-symlinkjoin-strip-paths-skip-missing \
  /nix/store/qmr9z86sy103hppw0i2qakvavz119l7h-diffoscope-333 \
  /nix/store/098w7p0sw1vf4gxxwhy2zrip6271r9a6-equal-contents-symlinkjoin-strip-paths-skip-not-directories \
  /nix/store/ggphyyfqjk9f848fq7mj0i77xl20gwjk-equal-contents-builddotnetmodule-uses-dotnet_root-from-dotnet-in-path-in-wrapper \
  /nix/store/f2sp6an97amrznnhx0nr0fr5n4bq31f7-equal-contents-symlinkjoin \
  /nix/store/9g0hipvclp9r46r52i10x9z18ra0is9a-equal-contents-replacevars-succeeds \
  /nix/store/yqgz2h78sg9l1dhww418f09n5d9zsgpa-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/2lqgiqwhxdrmjrcjk87cs119lphd3bvd-diffoscope-333 \
  /nix/store/kp9ghpnf4f56nvi61szr744hdk6vy326-fileMissing-failure-and-log-check \
  /nix/store/alg7gijvg8lfabmmgqim3w03zyxalz7i-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nv1qwd7rjz4vqhnraqr3shmsh7pd8q82-diffoscope-333 \
  /nix/store/r4553mh7kfhrlayqk959994ifxrxqpa9-equal-contents-symlinkjoin-strip-paths-skip-missing \
  /nix/store/gwd6k35a21rpzarg2haynanprxk2svg6-testEqualContents-fileDiff \
  /nix/store/678mr9d4d2grf008zxa1wsaq7wgj10rx-equal-contents-builddotnetmodule-sets-assemblycopyrightattribute-with-structured-attributes \
  /nix/store/hh38mxk9klw7kwkyhs0v1xz7i7lv4rwb-equal-contents-builddotnetmodule-sets-fallback-dotnet_root-in-wrapper \
  /nix/store/c5b00nrnkkzgxw3dkhaa0nr37pxpdr6v-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/f7l5jm01k1xbr0gqklh8cb4y5ylxf0xl-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/21x9gaqm55g6p2b4h0ha1srxhlm6wy7r-equal-contents-builddotnetmodule-produces-the-expected-output-when-called-with-a-recursive-function \
  /nix/store/1sipmmsmgcfvwn87nyjzlpj66alxg2zh-equal-contents-substitute-var \
  /nix/store/qcmnzbnvyis6jx6whh5pxwja3y9cp8n7-equal-contents-symlinkjoin-structured-attrs \
  /nix/store/hb5akzppb1ignhzqa6x1syi4xkqid1z5-diffoscope-333-man \
  /nix/store/7kfgbikgn4ar0g1g83wqd4zy8srckni5-equal-contents-the-same-executable-file-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/phz7cxgpmh3kcbdcp8ick8phpixq9jxc-equal-contents-the-same-directory-contents-at-different-paths-are-recognized-as-equal \
  /nix/store/g7s6siqnvcvylyxphiy64fq1bdxpvdlj-equal-contents-different-file-mode-bits-are-not-recognized-as-equal \
  /nix/store/wqqd4sw96h9vfdwf60zlvqrsvbvjvz3p-equal-contents-builddotnetmodule-produces-the-same-output-when-called-with-attrs-or-a-recursive-function \
  /nix/store/was4lmk8hb2kfkb9gbndcmxybhl5b4dd-equal-contents-substitute-single-replace \
  /nix/store/g6xp8kfm0ksf58rhpnqpr797dnb617ld-equal-contents-builddotnetmodule-uses-dotnet_root-from-dotnet-in-path-in-wrapper \
  /nix/store/i4hl8i3divwbsqw1wrc7y6i6m4yqkjd7-equal-contents-replacevars-succeeds \
  /nix/store/dx8y8311527c2v10n3ql9h5innpvd0b3-equal-contents-builddotnetmodule-uses-dotnet_root-from-environment-in-wrapper \
  /nix/store/kcsqdsp610yvsy8jrxkivzpnf594pllc-equal-contents-replacevars-succeeds \
  /nix/store/qs4jxvfiyz0n5djmwsy91gk23ny1zzw0-pgpdump-0.38 \
  /nix/store/wizwa3zwcxrh4bmq43d5hd0r9796spw9-diffoscope-333-dist \
  /nix/store/ipwl8yxn88ppiibrd7615kisssaji24i-equal-contents-replacevars-succeeds \
  /nix/store/c9figr66k0yr0g0da5wi3kgz3z6z2vdm-equal-contents-empty-file-and-directory-are-not-recognized-as-equal \
  /nix/store/l4d76cr87vzlm95yzdf99bl5yk4n0g2w-equal-contents-different-file-mode-bits-are-not-recognized-as-equal-in-directory \
  /nix/store/c61lid45yj08drfwhbxqm7a73wnqyvcm-equal-contents-symlinkjoin-strip-paths \
  /nix/store/jvrmn0dcmgbaazzg25g6nji9cdlxgymh-equal-contents-substitutions-spaces \
  /nix/store/dnyrgkl6d3cffqbq72yxn7j31l81pn90-equal-contents-substitute-string \
  /nix/store/lyssigmg421apwsc5czcgndd45a62095-equal-contents-symlinkjoin-strip-paths-skip-not-directories \
  /nix/store/cyj06bpb429p2n00023afwqwbmrvr9dx-diffoscope-333-man \
  /nix/store/zql3yc4gnyd3rdbdczc9l9x15ayz5639-diffoscope-333-dist \
  /nix/store/3vsvfzrzi0ybhpjirdvlvcf58vkcd401-equal-contents-replacevars-succeeds \
  /nix/store/yr0kkks8a1d4rcspl9al3i388qpmd28b-equal-contents-substitute-single-arg \
  /nix/store/27vrpv15ribs4hzp5qgkh7rhnqq5c32x-diffoscope-333 \
  /nix/store/9gz9y6kkz8dj7aqjrhh9gkzvhb41kj6x-equal-contents-non-existent-paths-are-not-recognized-as-equal \
  /nix/store/bzrcnd0bphbc7kfi63mjxdw2rxqgawrf-equal-contents-symlinkjoin \
  /nix/store/rzln0h1cggbnj1mqs0p96ysdycay5ggf-fileMissing-failure-and-log-check
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n424m1wbhx8fbhp7yic8613kqghrxbyi-pgpdump-0.38
```
---
### `x86_64-linux`

  :fast_forward: 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  :white_check_mark: 33 packages built:

- pgpdump
- diffoscopeMinimal
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.dotnet.final-attrs.output-matches-const
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.testers.testEqualContents.fileDiff
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- diffoscope

---
### `aarch64-linux`

  :fast_forward: 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  :white_check_mark: 33 packages built:

- pgpdump
- diffoscopeMinimal
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.dotnet.final-attrs.output-matches-const
- diffoscope

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  :x: 32 packages failed to build:

- diffoscope
- diffoscopeMinimal
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs

  :white_check_mark: 1 package built:

- pgpdump
