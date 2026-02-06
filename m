From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uuseg: set pname instead of name
Date: Fri, 06 Feb 2026 18:17:05 +0000
Message-ID: <484537.c3861930820@nixpkgs.nixlore.dev>
In-Reply-To: <484537@nixpkgs.nixlore.dev>
References: <484537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484537#issuecomment-3861930820
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484537`
Commit: [`25956178358a73025fdb52e9f0da275661f9ff76`](https://github.com/NixOS/nixpkgs/commit/25956178358a73025fdb52e9f0da275661f9ff76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25956178358a73025fdb52e9f0da275661f9ff76..pull/484537/head))
Merge: [`7f299de1f5bd9bdc99f1c5513d8233d2fe2618ea`](https://github.com/NixOS/nixpkgs/commit/7f299de1f5bd9bdc99f1c5513d8233d2fe2618ea)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/21746179652

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :white_check_mark: 44 packages built:

- docfd
- jackline
- ocamlPackages.cooltt
- ocamlPackages.ppx_python (ocamlPackages.janeStreet.ppx_python)
- ocamlPackages.lambda-term
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.ocp-browser
- ocamlPackages.pyml
- rtop (ocamlPackages.rtop)
- ocamlPackages.slug
- ocamlPackages.utop
- ocamlPackages.uuseg
- ocamlPackages.zed
- ocamlPackages_latest.cooltt
- ocamlPackages_latest.lambda-term
- ocamlPackages_latest.ocamlformat (ocamlPackages_latest.ocamlformat_0_28_1)
- ocamlPackages_latest.ocamlformat-lib
- ocamlPackages_latest.ocamlformat-mlx
- ocamlPackages_latest.ocamlformat-mlx-lib
- ocamlPackages_latest.ocp-browser
- ocamlPackages_latest.rtop
- ocamlPackages_latest.slug
- ocamlPackages_latest.utop
- ocamlPackages_latest.uuseg
- ocamlPackages_latest.zed
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- python313Packages.bap
- python313Packages.bap.dist
- python314Packages.bap
- python314Packages.bap.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ocamlPackages.ppx_python (ocamlPackages.janeStreet.ppx_python)
- ocamlPackages.pyml

  :white_check_mark: 54 packages built:

- coccinelle
- cvehound
- cvehound.dist
- docfd
- jackline
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxPackages.drbd (linuxKernel.packages.linux_6_12.drbd)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxPackages_latest.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxKernel.packages.linux_6_6.drbd
- ocamlPackages.cooltt
- ocamlPackages.lambda-term
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.ocp-browser
- rtop (ocamlPackages.rtop)
- ocamlPackages.slug
- ocamlPackages.utop
- ocamlPackages.uuseg
- ocamlPackages.zed
- ocamlPackages_latest.cooltt
- ocamlPackages_latest.lambda-term
- ocamlPackages_latest.ocamlformat (ocamlPackages_latest.ocamlformat_0_28_1)
- ocamlPackages_latest.ocamlformat-lib
- ocamlPackages_latest.ocamlformat-mlx
- ocamlPackages_latest.ocamlformat-mlx-lib
- ocamlPackages_latest.ocp-browser
- ocamlPackages_latest.rtop
- ocamlPackages_latest.slug
- ocamlPackages_latest.utop
- ocamlPackages_latest.uuseg
- ocamlPackages_latest.zed
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- python313Packages.bap
- python313Packages.bap.dist
- python314Packages.bap
- python314Packages.bap.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---

Error logs: `aarch64-linux`

ocamlPackages.pyml
<pre>PATH=/build/source/_build/install/default/bin:/nix/store/3dc0a16xicqab7lsbkgfl8n7licxzx5j-ocaml-5.3.0/bin:/nix/store/mrhagz4prm1sz7fwpal57w7vh7zkynk2-dune-3.20.2/bin:/nix/store/synnbbxmyf761xv58wj02spa696n12qv-ocaml5.3.0-findlib-1.9.8/bin:/nix/store/5vy9if7g007vb77al1d6xh0z178mfxn9-python3.13-numpy-2.3.5/bin:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/bin:/nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/bin:/nix/store/039c14w7a3ykwgr4lszjs53pizyw4vyv-python3.13-pygments-2.19.2/bin:/nix/store/y8zqyma7cklikqv6idi3f88323x52d5s-patchelf-0.15.2/bin:/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin:/nix/store/zhwzwprgz21jky80mzkdinzmqq4mq6k2-gcc-15.2.0/bin:/nix/store/hrzv5wvlrzffwnlc9fb9kr684cmaan4s-glibc-2.42-47-bin/bin:/nix/store/5pwllqskykz2by85b87kp1a8af587vcn-coreutils-9.9/bin:/nix/store/mnqi9bzf4f0d7say6zw9viasvpfy6ar6-binutils-wrapper-2.44/bin:/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin:/nix/store/5pwllqskykz2by85b87kp1a8af587vcn-coreutils-9.9/bin:/nix/store/5xiydli2zwmmk5a3diqvidb0ch6pz436-findutils-4.10.0/bin:/nix/store/3p0lmzbzcvzv2ydh6f7n5g3xmg0vn0dl-diffutils-3.12/bin:/nix/store/wl7cvwbv3p0ag201jry906ydpij3a9ij-gnused-4.9/bin:/nix/store/r21ffchrdgccar73w3skkah0aj15mj2b-gnugrep-3.12/bin:/nix/store/p1ff2bvyyb0vzskfkls91nvpf8g7zwcc-gawk-5.3.2/bin:/nix/store/p83mlijcdg429fj17frdcxv7jj9jnsqv-gnutar-1.35/bin:/nix/store/m97xrphxwp957cqp9kvv8l22spsivlw9-gzip-1.14/bin:/nix/store/rqhs9ir2hvvn2z1s1176sbmlsskqzg42-bzip2-1.0.8-bin/bin:/nix/store/3kv673isq6g7kqj1cf5fiq3524mdx4az-gnumake-4.4.1/bin:/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin:/nix/store/2q9n200ik0578cfarrxzk1d6h8mfmhzq-patch-2.8/bin:/nix/store/xh0xzzsx5idmz9v1brj6696lpfckg4bw-xz-5.8.2-bin/bin:/nix/store/d1b9r7ln7wx0mj3yfx6v828xrhhsv13n-file-5.45/bin
PYTHONHOME not set
DYLD_LIBRARY_PATH not set
DYLD_FALLBACK_LIBRARY_PATH not set
Initializing library...
Temporary set PYTHONPATH=&quot;/nix/store/5vy9if7g007vb77al1d6xh0z178mfxn9-python3.13-numpy-2.3.5/lib/python3.13/site-packages:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/site-packages:/nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/lib/python3.13/site-packages:/nix/store/llvdb2hyawckafb3h3x7mnv7b0bf2k5a-python3.13-decorator-5.2.1/lib/python3.13/site-packages:/nix/store/1bs274zl7x5knycwadf7k0kwsswaxwb4-python3.13-ipython-pygments-lexers-1.1.1/lib/python3.13/site-packages:/nix/store/039c14w7a3ykwgr4lszjs53pizyw4vyv-python3.13-pygments-2.19.2/lib/python3.13/site-packages:/nix/store/idgpyngrcm309l961cbzsqqcp3lz15cc-python3.13-jedi-0.19.2/lib/python3.13/site-packages:/nix/store/hgn8f6rysmmy2nij536fg58l80ns6cwc-python3.13-parso-0.8.5/lib/python3.13/site-packages:/nix/store/sczl1kazkrddwpqv9a8889bpza0mjd86-python3.13-matplotlib-inline-0.1.7/lib/python3.13/site-packages:/nix/store/w5337gllwa59pf4awfg7r55qjcfh89xd-python3.13-traitlets-5.14.3/lib/python3.13/site-packages:/nix/store/v3bfshwcrn7mlbdjhwvc3i5hda8zhcgy-python3.13-pexpect-4.9.0/lib/python3.13/site-packages:/nix/store/77kh3zjrnk9p6wn8amjz8ajdv0wc73hr-python3.13-ptyprocess-0.7.0/lib/python3.13/site-packages:/nix/store/nmma8rfil49asd91lyf88irzzfkqq09n-python3.13-prompt-toolkit-3.0.52/lib/python3.13/site-packages:/nix/store/7cxvc6kab6j0bdq6q7pgr337brfvgv16-python3.13-wcwidth-0.2.13/lib/python3.13/site-packages:/nix/store/w67w0ghb979z0c6ci37adr9000qdnc7x-python3.13-stack-data-0.6.3/lib/python3.13/site-packages:/nix/store/8spgh8bb2i3in830mj8dq6gkh10zbc8w-python3.13-asttokens-3.0.1/lib/python3.13/site-packages:/nix/store/k9jk85cqpb53rn0dv98bkfgc6fj9dk94-python3.13-executing-2.2.1/lib/python3.13/site-packages:/nix/store/l0fk9lfzynnnwf8314lkw7xgzj6pd725-python3.13-pure-eval-0.2.3/lib/python3.13/site-packages:/nix/store/4dkc3drx5bzhgdhvjl8vkd55dirzvbg0-python3.13-toml-0.10.2/lib/python3.13/site-packages::/nix/store/5vy9if7g007vb77al1d6xh0z178mfxn9-python3.13-numpy-2.3.5/lib/python3.13/site-packages:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/site-packages:/nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/lib/python3.13/site-packages:/nix/store/llvdb2hyawckafb3h3x7mnv7b0bf2k5a-python3.13-decorator-5.2.1/lib/python3.13/site-packages:/nix/store/1bs274zl7x5knycwadf7k0kwsswaxwb4-python3.13-ipython-pygments-lexers-1.1.1/lib/python3.13/site-packages:/nix/store/039c14w7a3ykwgr4lszjs53pizyw4vyv-python3.13-pygments-2.19.2/lib/python3.13/site-packages:/nix/store/idgpyngrcm309l961cbzsqqcp3lz15cc-python3.13-jedi-0.19.2/lib/python3.13/site-packages:/nix/store/hgn8f6rysmmy2nij536fg58l80ns6cwc-python3.13-parso-0.8.5/lib/python3.13/site-packages:/nix/store/sczl1kazkrddwpqv9a8889bpza0mjd86-python3.13-matplotlib-inline-0.1.7/lib/python3.13/site-packages:/nix/store/w5337gllwa59pf4awfg7r55qjcfh89xd-python3.13-traitlets-5.14.3/lib/python3.13/site-packages:/nix/store/v3bfshwcrn7mlbdjhwvc3i5hda8zhcgy-python3.13-pexpect-4.9.0/lib/python3.13/site-packages:/nix/store/77kh3zjrnk9p6wn8amjz8ajdv0wc73hr-python3.13-ptyprocess-0.7.0/lib/python3.13/site-packages:/nix/store/nmma8rfil49asd91lyf88irzzfkqq09n-python3.13-prompt-toolkit-3.0.52/lib/python3.13/site-packages:/nix/store/7cxvc6kab6j0bdq6q7pgr337brfvgv16-python3.13-wcwidth-0.2.13/lib/python3.13/site-packages:/nix/store/w67w0ghb979z0c6ci37adr9000qdnc7x-python3.13-stack-data-0.6.3/lib/python3.13/site-packages:/nix/store/8spgh8bb2i3in830mj8dq6gkh10zbc8w-python3.13-asttokens-3.0.1/lib/python3.13/site-packages:/nix/store/k9jk85cqpb53rn0dv98bkfgc6fj9dk94-python3.13-executing-2.2.1/lib/python3.13/site-packages:/nix/store/l0fk9lfzynnnwf8314lkw7xgzj6pd725-python3.13-pure-eval-0.2.3/lib/python3.13/site-packages:/nix/store/4dkc3drx5bzhgdhvjl8vkd55dirzvbg0-python3.13-toml-0.10.2/lib/python3.13/site-packages:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python313.zip:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/lib-dynload&quot;.
Trying to load &quot;/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/libpython3.13.so.1.0&quot;.
Library &quot;/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/libpython3.13.so.1.0&quot; has been loaded.
platform: linux
build info: main, Dec  5 2025, 16:06:33
Not a debug build.
Starting tests...
Temporary set PYTHONPATH=&quot;/nix/store/5vy9if7g007vb77al1d6xh0z178mfxn9-python3.13-numpy-2.3.5/lib/python3.13/site-packages:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/site-packages:/nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/lib/python3.13/site-packages:/nix/store/llvdb2hyawckafb3h3x7mnv7b0bf2k5a-python3.13-decorator-5.2.1/lib/python3.13/site-packages:/nix/store/1bs274zl7x5knycwadf7k0kwsswaxwb4-python3.13-ipython-pygments-lexers-1.1.1/lib/python3.13/site-packages:/nix/store/039c14w7a3ykwgr4lszjs53pizyw4vyv-python3.13-pygments-2.19.2/lib/python3.13/site-packages:/nix/store/idgpyngrcm309l961cbzsqqcp3lz15cc-python3.13-jedi-0.19.2/lib/python3.13/site-packages:/nix/store/hgn8f6rysmmy2nij536fg58l80ns6cwc-python3.13-parso-0.8.5/lib/python3.13/site-packages:/nix/store/sczl1kazkrddwpqv9a8889bpza0mjd86-python3.13-matplotlib-inline-0.1.7/lib/python3.13/site-packages:/nix/store/w5337gllwa59pf4awfg7r55qjcfh89xd-python3.13-traitlets-5.14.3/lib/python3.13/site-packages:/nix/store/v3bfshwcrn7mlbdjhwvc3i5hda8zhcgy-python3.13-pexpect-4.9.0/lib/python3.13/site-packages:/nix/store/77kh3zjrnk9p6wn8amjz8ajdv0wc73hr-python3.13-ptyprocess-0.7.0/lib/python3.13/site-packages:/nix/store/nmma8rfil49asd91lyf88irzzfkqq09n-python3.13-prompt-toolkit-3.0.52/lib/python3.13/site-packages:/nix/store/7cxvc6kab6j0bdq6q7pgr337brfvgv16-python3.13-wcwidth-0.2.13/lib/python3.13/site-packages:/nix/store/w67w0ghb979z0c6ci37adr9000qdnc7x-python3.13-stack-data-0.6.3/lib/python3.13/site-packages:/nix/store/8spgh8bb2i3in830mj8dq6gkh10zbc8w-python3.13-asttokens-3.0.1/lib/python3.13/site-packages:/nix/store/k9jk85cqpb53rn0dv98bkfgc6fj9dk94-python3.13-executing-2.2.1/lib/python3.13/site-packages:/nix/store/l0fk9lfzynnnwf8314lkw7xgzj6pd725-python3.13-pure-eval-0.2.3/lib/python3.13/site-packages:/nix/store/4dkc3drx5bzhgdhvjl8vkd55dirzvbg0-python3.13-toml-0.10.2/lib/python3.13/site-packages::/nix/store/5vy9if7g007vb77al1d6xh0z178mfxn9-python3.13-numpy-2.3.5/lib/python3.13/site-packages:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/site-packages:/nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/lib/python3.13/site-packages:/nix/store/llvdb2hyawckafb3h3x7mnv7b0bf2k5a-python3.13-decorator-5.2.1/lib/python3.13/site-packages:/nix/store/1bs274zl7x5knycwadf7k0kwsswaxwb4-python3.13-ipython-pygments-lexers-1.1.1/lib/python3.13/site-packages:/nix/store/039c14w7a3ykwgr4lszjs53pizyw4vyv-python3.13-pygments-2.19.2/lib/python3.13/site-packages:/nix/store/idgpyngrcm309l961cbzsqqcp3lz15cc-python3.13-jedi-0.19.2/lib/python3.13/site-packages:/nix/store/hgn8f6rysmmy2nij536fg58l80ns6cwc-python3.13-parso-0.8.5/lib/python3.13/site-packages:/nix/store/sczl1kazkrddwpqv9a8889bpza0mjd86-python3.13-matplotlib-inline-0.1.7/lib/python3.13/site-packages:/nix/store/w5337gllwa59pf4awfg7r55qjcfh89xd-python3.13-traitlets-5.14.3/lib/python3.13/site-packages:/nix/store/v3bfshwcrn7mlbdjhwvc3i5hda8zhcgy-python3.13-pexpect-4.9.0/lib/python3.13/site-packages:/nix/store/77kh3zjrnk9p6wn8amjz8ajdv0wc73hr-python3.13-ptyprocess-0.7.0/lib/python3.13/site-packages:/nix/store/nmma8rfil49asd91lyf88irzzfkqq09n-python3.13-prompt-toolkit-3.0.52/lib/python3.13/site-packages:/nix/store/7cxvc6kab6j0bdq6q7pgr337brfvgv16-python3.13-wcwidth-0.2.13/lib/python3.13/site-packages:/nix/store/w67w0ghb979z0c6ci37adr9000qdnc7x-python3.13-stack-data-0.6.3/lib/python3.13/site-packages:/nix/store/8spgh8bb2i3in830mj8dq6gkh10zbc8w-python3.13-asttokens-3.0.1/lib/python3.13/site-packages:/nix/store/k9jk85cqpb53rn0dv98bkfgc6fj9dk94-python3.13-executing-2.2.1/lib/python3.13/site-packages:/nix/store/l0fk9lfzynnnwf8314lkw7xgzj6pd725-python3.13-pure-eval-0.2.3/lib/python3.13/site-packages:/nix/store/4dkc3drx5bzhgdhvjl8vkd55dirzvbg0-python3.13-toml-0.10.2/lib/python3.13/site-packages:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python313.zip:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13:/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/python3.13/lib-dynload&quot;.
Trying to load &quot;/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/lib/libpython3.13.so.1.0&quot;.
&gt;&gt;&gt; ...
&gt;&gt;&gt;
/nix/store/zgwbiyyl1dx01m5r9k9k8scny8nsx0k6-python3.13-ipython-9.7.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
  warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;
Done: 98% (98/99, 1 left) (jobs: 1)
                                   </pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- coccinelle
- cvehound
- cvehound.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

  :white_check_mark: 44 packages built:

- docfd
- jackline
- ocamlPackages.cooltt
- ocamlPackages.ppx_python (ocamlPackages.janeStreet.ppx_python)
- ocamlPackages.lambda-term
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.ocp-browser
- ocamlPackages.pyml
- rtop (ocamlPackages.rtop)
- ocamlPackages.slug
- ocamlPackages.utop
- ocamlPackages.uuseg
- ocamlPackages.zed
- ocamlPackages_latest.cooltt
- ocamlPackages_latest.lambda-term
- ocamlPackages_latest.ocamlformat (ocamlPackages_latest.ocamlformat_0_28_1)
- ocamlPackages_latest.ocamlformat-lib
- ocamlPackages_latest.ocamlformat-mlx
- ocamlPackages_latest.ocamlformat-mlx-lib
- ocamlPackages_latest.ocp-browser
- ocamlPackages_latest.rtop
- ocamlPackages_latest.slug
- ocamlPackages_latest.utop
- ocamlPackages_latest.uuseg
- ocamlPackages_latest.zed
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- python313Packages.bap
- python313Packages.bap.dist
- python314Packages.bap
- python314Packages.bap.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 50 packages built:

- coccinelle
- cvehound
- cvehound.dist
- docfd
- jackline
- ocamlPackages.cooltt
- ocamlPackages.ppx_python (ocamlPackages.janeStreet.ppx_python)
- ocamlPackages.lambda-term
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.ocp-browser
- ocamlPackages.pyml
- rtop (ocamlPackages.rtop)
- ocamlPackages.slug
- ocamlPackages.utop
- ocamlPackages.uuseg
- ocamlPackages.zed
- ocamlPackages_latest.cooltt
- ocamlPackages_latest.lambda-term
- ocamlPackages_latest.ocamlformat (ocamlPackages_latest.ocamlformat_0_28_1)
- ocamlPackages_latest.ocamlformat-lib
- ocamlPackages_latest.ocamlformat-mlx
- ocamlPackages_latest.ocamlformat-mlx-lib
- ocamlPackages_latest.ocp-browser
- ocamlPackages_latest.rtop
- ocamlPackages_latest.slug
- ocamlPackages_latest.utop
- ocamlPackages_latest.uuseg
- ocamlPackages_latest.zed
- ocamlformat_0_19_0
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- python313Packages.bap
- python313Packages.bap.dist
- python314Packages.bap
- python314Packages.bap.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
