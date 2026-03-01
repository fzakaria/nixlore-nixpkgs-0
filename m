From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice
Date: Sun, 01 Mar 2026 19:35:47 +0000
Message-ID: <495591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495591
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Add `libreoffice` to `environment.systemPackages`.


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
16/1320error: Cannot build '/nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset
       Last 2 log lines:
       > cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
       > Try 'cp --help' for more information.
       For full logs, run:
         nix log /nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv
error: Cannot build '/nix/store/3jfbc1vhp0z87gdbrf2lxsmzhmnm1wq8-fonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9i1i78kr2z14vv1lmr26fkcq4f9byp0q-fonts.conf
error: Cannot build '/nix/store/ngjcif1m2midmmqxb0ihyh9gplnzqakz-libreoffice-25.2.6.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k7mfwmfyf0qz59r1sm8cv1qv8k39piw4-libreoffice-25.2.6.2
error: Cannot build '/nix/store/9nan69dn2xfmqln7cdjd057frma4wncl-libreoffice-25.2.6.2-wrapped.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yw9sz5q0xc6d783q79ak6zp4gjvzw7dx-libreoffice-25.2.6.2-wrapped
error: Cannot build '/nix/store/6qdld9ci62giysd8f43s9m2zd20ri49b-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qqk1lv0mhfsqqv0qvsc6a2hzqbfnpnzn-home-manager-path
error: Cannot build '/nix/store/7vwahb0fglfp20x162yw1xnyxb11czcv-libreoffice-25.2.6.2-wrapped-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m3lacvw5km2nvhiyav1avap2m9qbcr71-libreoffice-25.2.6.2-wrapped-fish-completions
error: Cannot build '/nix/store/ijmq95c9415wp3xarsn3jcqj613i00cm-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fps8kx89j0i4acrhhl1f1mc00prv1685-man-paths
[16/229/1021 built (1 failed), 16/1713/1958 copied (17948.4/26245.4 MiB), 5364.3/7518.6 MiB DL] building plymouth-themes^C⏎                                ❯ sudo nixos-rebuild switch --flake ~/.dotfiles#dastarruer --impure
[sudo] password for dastarruer: 
building the system configuration...
trace: Obsolete option `textfox.config.tabs.vertical.margin' is used. It was renamed to `textfox.config.tabs.vertical.sidebery.margin'.
error: Cannot build '/nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset
       Last 2 log lines:
       > cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
       > Try 'cp --help' for more information.
       For full logs, run:
         nix log /nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv
error: Cannot build '/nix/store/3jfbc1vhp0z87gdbrf2lxsmzhmnm1wq8-fonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9i1i78kr2z14vv1lmr26fkcq4f9byp0q-fonts.conf
error: Cannot build '/nix/store/ngjcif1m2midmmqxb0ihyh9gplnzqakz-libreoffice-25.2.6.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k7mfwmfyf0qz59r1sm8cv1qv8k39piw4-libreoffice-25.2.6.2
error: Cannot build '/nix/store/9nan69dn2xfmqln7cdjd057frma4wncl-libreoffice-25.2.6.2-wrapped.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yw9sz5q0xc6d783q79ak6zp4gjvzw7dx-libreoffice-25.2.6.2-wrapped
error: Cannot build '/nix/store/6qdld9ci62giysd8f43s9m2zd20ri49b-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qqk1lv0mhfsqqv0qvsc6a2hzqbfnpnzn-home-manager-path
error: Cannot build '/nix/store/7vwahb0fglfp20x162yw1xnyxb11czcv-libreoffice-25.2.6.2-wrapped-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m3lacvw5km2nvhiyav1avap2m9qbcr71-libreoffice-25.2.6.2-wrapped-fish-completions
error: Cannot build '/nix/store/ijmq95c9415wp3xarsn3jcqj613i00cm-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fps8kx89j0i4acrhhl1f1mc00prv1685-man-paths
error: Cannot build '/nix/store/4996pbdqipmxdppiialj5fn84q4y003j-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cs9w8kribqjbnc49qil1qsyildbfnlqn-home-manager-generation
error: Cannot build '/nix/store/2pif365khz2mp0zpc9d8zvrdjcjrvbnd-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qq0izhhnaymq7lrww32ny7ff80dyi6j2-user-environment
error: Cannot build '/nix/store/jq6nsz4iai2zgff767h6man9ckjzf6hs-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/myq8c08kyhm6cyzdv7sf6fk1qvki8hbh-etc
error: Cannot build '/nix/store/0xhs41nn7fldrlwq9zdpwagba5fi6ky5-nixos-system-dastarruer-26.05.20260227.dd9b079.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b37a2ar48r9i2hnynhn6zdimvygp3fa7-nixos-system-dastarruer-26.05.20260227.dd9b079
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@7c6f434c 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495591
