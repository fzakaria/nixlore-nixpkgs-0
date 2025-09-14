From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lix
Date: Sun, 14 Sep 2025 09:05:24 +0000
Message-ID: <442859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442859
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix.package = pkgs.lix;

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
st-1.87.0/lib/libboost_container.so.1.87.0 /nix/store/6inpywqa7f4njlq1i0bmkznxn5y5x69g-capnproto-1.2.0/lib/libkj-async.so /nix/store/6inpywqa7f4njlq1i0bmkznxn5y5x69g-capnproto-1.2.0/lib/libkj.so /nix/store/jap6dd4lrpfjqdv1d335jx9h1anxgyng-libseccomp-2.6.0-lib/lib/libseccomp.so /nix/store/8bsyjdxv61ha88hjrpgl6nyfjxfqnphx-sqlite-3.50.2/lib/libsqlite3.so /nix/store/0ncz9ijx5slwskb2bbbacygs8apnm6rg-libsodium-1.0.20/lib/libsodium.so /nix/store/g3vj4z918zal30klpdd9papkavis01sh-curl-8.14.1/lib/libcurl.so /nix/store/gi615r79j260ihhzdkhrg6qva9wfrbyy-openssl-3.5.1/lib/libcrypto.so /nix/store/yphx8nras00a476r7081dgadkwcym18y-aws-sdk-cpp-1.11.612/lib/libaws-cpp-sdk-core.so /nix/store/yphx8nras00a476r7081dgadkwcym18y-aws-sdk-cpp-1.11.612/lib/libaws-cpp-sdk-s3.so /nix/store/yphx8nras00a476r7081dgadkwcym18y-aws-sdk-cpp-1.11.612/lib/libaws-cpp-sdk-transfer.so -Wl,--end-group > clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument] > ninja: build stopped: subcommand failed. For full logs, run 'nix log /nix/store/xbbaz5jid8gpxcm5m422vr6nql3s893h-lix-2.93.3.drv'. error: 1 dependencies of derivation '/nix/store/q1yczz5ymlk3q6vlbs9iln3bn4h0rkf2-system-path.drv' failed to build error: 1 dependencies of derivation '/nix/store/sryls8z29pak9xyqsmr3yd5237vl727g-system-units.drv' failed to build error: 1 dependencies of derivation '/nix/store/mv8vax7g8vbx0zmngqqspv1xaxbjyxlf-nix.conf.drv' failed to build error: 1 dependencies of derivation '/nix/store/dsqax4i8zf47z3wgwbgxk039mrgyv8h9-tmpfiles.d.drv' failed to build error: 1 dependencies of derivation '/nix/store/d9vqkk1z6ivm1pbsv0jpmlskjmvrsgjk-user-units.drv' failed to build error: 1 dependencies of derivation '/nix/store/962s8jkqs784cgjp1ici8z21w4q205gj-system-shutdown.drv' failed to build error: 1 dependencies of derivation '/nix/store/a9a47mbsvsysj56b47wy0lqq447v85pn-system-generators.drv' failed to build error: 1 dependencies of derivation '/nix/store/bfsnvzi03v1h5csahkk9y37y5z8fyf59-user-generators.drv' failed to build error: 1 dependencies of derivation '/nix/store/a45l9bvzk06dyv00rg2hh3za0jaxk5xr-nixos-rebuild-ng-0.0.0.drv' failed to build error: 1 dependencies of derivation '/nix/store/yq9kxh90js3gh3z9zvdik44y1dq09j73-unit-nix-optimise.service.drv' failed to build error: 1 dependencies of derivation '/nix/store/gd92lyraisy49mhs8ppjj4h2vwgd05ns-unit-nix-daemon.service.drv' failed to build error: 1 dependencies of derivation '/nix/store/16fknw65d54qrvgmv9safslm6gxqrqj3-lix-2.93.3_fish-completions.drv' failed to build error: 1 dependencies of derivation '/nix/store/h25gmmmcya4brb7mszcfc99l9k17xcdy-prologue.sh.drv' failed to build error: 1 dependencies of derivation '/nix/store/05p16dh5cg9frgdxb1gf263p86qqg7lh-unit-script-nix-gc-start.drv' failed to build error: 1 dependencies of derivation '/nix/store/f0dr2xi6l0kq9y842q7i897vkmqysjp4-activation-script.drv' failed to build error: 8 dependencies of derivation '/nix/store/3825lm597jn5245ay4wbl9j9mn3kgp59-etc.drv' failed to build error: 1 dependencies of derivation '/nix/store/izirs1f9ccfpfiw92k84jvlxs5qc73py-dbus-1.drv' failed to build error: 1 dependencies of derivation '/nix/store/d9n1f13cj5nk17q9jwdav2649i1q7rjk-X-Restart-Triggers-polkit.drv' failed to build error: 1 dependencies of derivation '/nix/store/35n1ap2hdrqmgqrqykkhw6j6mq7bwg14-X-Restart-Triggers-nix-daemon.drv' failed to build error: 1 dependencies of derivation '/nix/store/r32671a5p0bax42gn7sgp45kd8jzf2im-X-Restart-Triggers-systemd-tmpfiles-resetup.drv' failed to build error: 1 dependencies of derivation '/nix/store/8lkx2xy1myyqcmx9s5v6n71cs0raf292-nixos-rebuild-ng-0.0.0_fish-completions.drv' failed to build error: 1 dependencies of derivation '/nix/store/lwnw229543mk7qpayi3gbnmyv5671v4b-system_fish-completions.drv' failed to build error: 1 dependencies of derivation '/nix/store/d7rjlm4ram7ifad67pl4yc14sv8gy97j-nix-direnv-3.1.0.drv' failed to build error: 1 dependencies of derivation '/nix/store/7w438xgi30dly1wbb65gl2ij8ccr57sz-unit-nix-gc.service.drv' failed to build error: 1 dependencies of derivation '/nix/store/z9hi185pfg7wkc2wwwi7g3k94p3f9k58-home-manager-generation.drv' failed to build error: 1 dependencies of derivation '/nix/store/c3n1k34029hw2bi1642cz61g7vblxivl-nixos-system-loneros-25.11.20250913.6d7ec06.drv' failed to build ┏━ 1 Errors: ┃ error: builder for '/nix/store/xbbaz5jid8gpxcm5m422vr6nql3s893h-lix-2.93.3.drv' failed with exit code 1; ┃ last 25 log lines: ┃ > [211/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [212/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [213/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [214/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > FAILED: [code=1] lix/libcmd/liblixcmd.so.p/markdown.cc.o ┃ > clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libexpr -Ilix/… ┃ > ../lix/libcmd/markdown.cc:18:10: error: field designator 'cols' does not refer to any field in type 'struct lowdown_opts' ┃ > 18 | .cols = (size_t) std::max(windowWidth - 5, 60), ┃ > | ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ┃ > ../lix/libcmd/markdown.cc:19:10: error: field designator 'hmargin' does not refer to any field in type 'struct lowdown_opts' ┃ > 19 | .hmargin = 0, ┃ > | ~^~~~~~~~~~~ ┃ > ../lix/libcmd/markdown.cc:20:10: error: field designator 'vmargin' does not refer to any field in type 'struct lowdown_opts' ┃ > 20 | .vmargin = 0, ┃ > | ~^~~~~~~~~~~ ┃ > 3 errors generated. ┃ > [215/524] clang++ -Ilix/libexpr/liblixexpr.so.p -Ilix/libexpr -I../lix/libexpr -Ilix/libmain -I../lix/libmain -I. -I.. -Ili… ┃ > [216/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [217/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [218/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [219/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [220/524] clang++ -Ilix/libcmd/liblixcmd.so.p -Ilix/libcmd -I../lix/libcmd -I. -I.. -Ilix/libutil -Ilix/libstore -Ilix/libe… ┃ > [221/524] clang++ -o lix/libstore/liblixstore.so lix/libstore/liblixstore.so.p/trace-probes.o lix/libstore/liblixstore.so.… ┃ > clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument] ┃ > ninja: build stopped: subcommand failed. ┃ For full logs, run 'nix log /nix/store/xbbaz5jid8gpxcm5m422vr6nql3s893h-lix-2.93.3.drv'. ┣━ Dependency Graph:
```

### Additional context

_No response_

### System metadata

  ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-zen1, NixOS, 25.11 (Xantusia), 25.11.20250911.d33e926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/loner/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/loner/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/loner/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/loner/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9vmv9w3rn5jr4r0v3ash0ndja3x0lagy-lix-2.93.3/share`
 - channels(root): `"nixos-25.05, nixpkgs"`
 - nixpkgs: `/nix/store/hygg39gpg2sm433smv0j49xz8x62sfln-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442859
