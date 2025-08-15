From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ansible-compat
Date: Fri, 15 Aug 2025 17:33:35 +0000
Message-ID: <434027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434027
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Getting
```
error: hash mismatch in fixed-output derivation '/nix/store/4028iiihymva8fsf6ry8vvp2akxxa4sr-source.drv':
         specified: sha256-h6zj7X560YMnc4mPoRtpzTGcFWh+u7sQ1bc9iswOGb4=
            got:    sha256-MNFIyyJV2zfvhThHJXzSYkC2mYd5z6Q6qNbYJBhS2Vs=
```
while installing from master branch

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
warning: Git tree '/etc/nixos' is dirty
debug: nixos_rebuild.process: calling run with args=['nix-channel', '--update', 'nixos'], kwargs={}, extra_env=None
unpacking 1 channels...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos?submodules=1#nixosConfigurations."default".config.system.build.nixos-rebuild', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
warning: Git tree '/etc/nixos' is dirty
debug: nixos_rebuild.process: captured output with stdout='/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-channel', '--update', 'nixos'], kwargs={}, extra_env=None
unpacking 1 channels...
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos?submodules=1#nixosConfigurations."default".config.system.build.toplevel', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
warning: Git tree '/etc/nixos' is dirty
these 87 derivations will be built:
  /nix/store/1qc3632343csix1r312m779y4wkil2db-linux-6.16.1.tar.xz.drv
  /nix/store/7pm9p4pxh1ziryv5j0zlcd82ai0l7597-linux-config-6.16.1.drv
  /nix/store/rmnk9z52vv50kqqqjqaqfxf23l5zs6qw-linux-6.16.1.drv
  /nix/store/07a5sg1ilydcw06wy8kfbjbxyn1vwdaw-v4l2loopback-0.15.1-6.16.1.drv
  /nix/store/0d9xii930h0zfd4yzkhw7yzs8kqxwp51-etc-ssh-ssh_config.drv
  /nix/store/lwpaf8wnqy3sjqrfcaj3aj9nw4bvnfr8-source.drv
  /nix/store/ikbk7y3zmd21gggran25d6jgyf9hinc2-gvproxy-0.8.7.drv
  /nix/store/xp96wz7s3cv7g4jsbg240b7f9kiawp92-pythoncheck.sh.drv
  /nix/store/nbck4m0zfznrsa7alsgbp2i406ym2k16-pythoncheck.sh.drv
  /nix/store/sgs9ymd73bph0whrkr9slibsg5zx052d-python3-3.13.5-env.drv
  /nix/store/7l2k4zfb9az5yrv7i0i4mx47q4qgdjq6-replace-workspace-values.drv
  /nix/store/wlzgpimigl9151n5vbm5xzwwimwm7bqv-pythoncheck.sh.drv
  /nix/store/shf9jphskf3fqcxnvjac04g0hmzkgzk3-pythoncheck.sh.drv
  /nix/store/vh3184sy478c4v9942yapfsak6piyiax-fetch-cargo-vendor-util.drv
  /nix/store/birrcjnmfmq57chpixzqg5r8hmcq41c4-aardvark-dns-1.16.0-vendor-staging.drv
  /nix/store/flhaf3j1vqnq0mi8wy2sikbfl9qrcmxy-aardvark-dns-1.16.0-vendor.drv
  /nix/store/jk6x6853wv8dnmfh56crfl5bm4yqwjsg-aardvark-dns-1.16.0.drv
  /nix/store/c5hxmy30j1gy72ar6f2wahaqvj9c18fs-podman-helper-binary-wrapper.drv
  /nix/store/jjnm076imkslj3smmn12y5yafqayv201-hardcode-paths.patch.drv
  /nix/store/bfjmaixg8waf55q2wrsnq22sdn0iy56n-podman-5.5.2.drv
  /nix/store/1hbkjj2sziz5wll12dkzz992g5bi2vp5-podman-tmpfiles-nixos.drv
  /nix/store/1ricfnwlf163gmzbcq9xzxpx0wqy0ja6-unit-virtlockd.service.drv
  /nix/store/w50bm5xwgcj5jiy02d89kry2932pymkk-hyprland-0.50.0+date=2025-08-15_edc473e.drv
  /nix/store/n6xr9pfb1x0hkiyv1sji4f151xaff8q3-desktops.drv
  /nix/store/24mp0xdn3gl26ccpjpm5bz8gy4hxvdg8-config.ini.drv
  /nix/store/29n2dq7mshsbarpmsd6xpdgdpc55q0b8-nginx-language-server-0.9.0.drv
  /nix/store/34w6awgvingms8m2n1jnmwnyzwh172i2-xdg-desktop-portal-hyprland-1.3.10+date=2025-07-27_371b96b.drv
  /nix/store/7wmdqc4nwfdwfj0l4rb3dahlvna2mrym-source.drv
  /nix/store/8pxc7wak0r8mmc04msi0k6qvpz2q7chx-kubectl-1.33.4.drv
  /nix/store/3dxvyl2512z0gfi51y3741k953mxh8qj-kubecolor-0.5.1.drv
  /nix/store/4028iiihymva8fsf6ry8vvp2akxxa4sr-source.drv
  /nix/store/hcpp10smjibabc2j2948di0v4i6zah2h-python3.13-ansible-compat-25.8.0.drv
  /nix/store/b7q29czm6y4ws716c198y7iynmsfimlx-ansible-lint-25.7.0.drv
  /nix/store/crzgz6xyl9gc7sn725hqkx7646q6nqx1-hyprshot-1.3.0.drv
  /nix/store/xnbwh8rhc35hsndcvr6013p4h764v1yb-minikube-1.36.0.drv
  /nix/store/3c0ijywz2ry13a0gqz8i6wkhbbawjv70-home-manager-path.drv
  /nix/store/mqlfryj1894l9k67gpdyyvw452zla3qa-nvidia-x11-580.76.05-6.16.1.drv
  /nix/store/3v56ch8hnddv36wg8431ziqwhy884pzn-user-generators.drv
  /nix/store/3vh3yqm30x4j3z5g2fsma9mk8265bnyp-unit-podman-prune.service.drv
  /nix/store/8fjgk68jq9ijnmk41k1qq4vkd8ab5w2r-nvidia-settings-580.76.05.drv
  /nix/store/lpa7v4xqb37q64gljf62wr47qp0c4fzy-options.json.drv
  /nix/store/i5iqv09cchgwp9v3w0p0lgy6fd16yzlm-nixos-manual-html.drv
  /nix/store/cg2nmlz541bi75g22m2dchfy4y2j45mw-nixos-help.drv
  /nix/store/g86xga02mhwzb484k0d4kb7mkl84j2gr-nixos-help.drv
  /nix/store/ld099zlg4jr4p628xwn2znii01qs3429-nixos-configuration-reference-manpage.drv
  /nix/store/w5f4q12ax2l312yrda960ikd9rz9jqcv-podman-docker-compat-5.5.2.drv
  /nix/store/nqcrmc1p2g9961zxhwp7zz2nbq75xm2l-system-path.drv
  /nix/store/c42hvhlczlx8hw0l76mfnc8lba90d6v5-dbus-1.drv
  /nix/store/xnmwblj8a882jildzmmlgng3h2mvagld-X-Restart-Triggers-dbus.drv
  /nix/store/43111n42142wcqs6vxw7q8j1c9mgrp7q-unit-dbus.service.drv
  /nix/store/4il4fzb27hjbzwfm6p7m35h7hv18sa8q-unit-nvidia-suspend.service.drv
  /nix/store/p6hbxx6dawg8ks74wlhfricx2pchgzmj-graphics-drivers.drv
  /nix/store/q7l6fy869fjbpyza1964h6wqqz5n9la8-graphics-driver.conf.drv
  /nix/store/mci1fk62m1nf7z89glkzrmc0dr33kl5z-tmpfiles.d.drv
  /nix/store/r0kfcvbgzw4ma958y9v6lnd1nbjck0h2-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/5dv8jawva521rkhcdylvgq3z64b9pn6s-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/mms5y8xdg9iifm9yv0sh15hmy0hbjczs-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/v5s988nmxcm0yb4bxl57pr83x5rgspw3-home-manager-files.drv
  /nix/store/vcjx7w7kgf4lvnz37qp1ncx3jxjg1mjv-activation-script.drv
  /nix/store/i720nlapbi4ydk9mz9jmw2pavpcrmdi0-home-manager-generation.drv
  /nix/store/863fabxw92kl7ksf2zbm664gs7amnkpp-unit-home-manager-karimi.service.drv
  /nix/store/8rzqx20y8sd9194q5866h36zm80vsbw3-unit-nvidia-hibernate.service.drv
  /nix/store/il6xw96mafm8rvkikffw8yk3vxk7b81s-unit-nvidia-resume.service.drv
  /nix/store/jdzxxbn3zpw23zqh4xxvmxhv4yglp7zy-unit-libvirt-guests.service.drv
  /nix/store/kxznhd6pnnvji432j09lydcf3fhdg9hw-unit-virtlogd.service.drv
  /nix/store/7x0h79k6vw42ab3iy86inkxq25xkc9xs-unit-script-libvirtd-config-start.drv
  /nix/store/nf8zzh3vkk9ii270a9zk00a4j0cc5g3p-unit-libvirtd-config.service.drv
  /nix/store/7w0m08vdcddr38iiw3p2xi4la7iqls5k-X-Restart-Triggers-polkit.drv
  /nix/store/qbd882w3n4q98z8s81nnc4j8gm64d7cx-unit-polkit.service.drv
  /nix/store/v31xnlv2glc7vyb3rvrzzn5sh5nf0n7i-unit-dbus.service.drv
  /nix/store/5adzb0milw27mpmfv6smv95g8mindf52-system-units.drv
  /nix/store/61sz2cl1b9agnk3w8prawxw956hy63aj-linux-6.16.1-modules.drv
  /nix/store/wp31v4m91s0xmv5r3wwknjmalcim1q4r-set-environment.drv
  /nix/store/9za6x554ilw8cll69lavmz8v6q0hz3z3-etc-zshenv.drv
  /nix/store/h1rl4a37bga4dbnii859gxp4z8mlnnza-etc-profile.drv
  /nix/store/lb93ixld134vx5rmxmiwvhak086rg04s-user-units.drv
  /nix/store/lpk37a1ry71xy1a2yk44ykyvk460r0yw-etc-pam-environment.drv
  /nix/store/p9yinc8bgid1b510smwl0svzc18g1b7q-firmware.drv
  /nix/store/n0gl97a5vm30f72h7ris07mrn1gxvn55-etc-modprobe.d-firmware.conf.drv
  /nix/store/r247rk9mlprdgj48hpk7py6hxsacd8x2-system-generators.drv
  /nix/store/yvqsbgx8fhpk771gqa5rqszn9hln9pjn-system-shutdown.drv
  /nix/store/6582n1qzkk40mf67wlckkkbffx4cv4sr-etc.drv
  /nix/store/6y7giklg42i4m9q5jjjj59igsyqcj8rh-linux-6.16.1-modules-shrunk.drv
  /nix/store/ycpsvpb3l0v91djljjfga93hwj3994rw-closure-info.drv
  /nix/store/ba123kd2b9k8r2d4740vabq27hgvzqra-initrd-linux-6.16.1.drv
  /nix/store/9nm84n7f6wwl8zhrn51xbv9x48rxp1yd-boot.json.drv
  /nix/store/wc4g15ria0yrslxmvhyvd72kbbb4m3m3-nixos-system-Karimihub-25.11.20250815.8cd124c.drv
these 9 paths will be fetched (5.89 MiB download, 26.22 MiB unpacked):
  /nix/store/ci7a9zdzvx2vp6hhmrgci94qpx17mn5a-auditable-cargo-1.88.0
  /nix/store/89wyrbaj0h8wyj5svcv9vcshr7aqzzaw-docker-machine-kvm2-1.36.0
  /nix/store/8lskiy6lrhx3pdp1f853i668x78lmf35-hexdump-util-linux-minimal-2.41
  /nix/store/8ns47cbdic2ywlgmnh6z46pfpqjgf6ls-libvirt-glib-5.0.0
  /nix/store/jiadhn4kg8wpc7m9bj0ybxb11pd7qs40-nekoray-4.3.7
  /nix/store/b1pqdsdq1xx1fddv2gjc2p7xjdwc4lgc-python3.13-flake8-7.3.0
  /nix/store/m6iqxrsjdhpsb25cp37l7ayrkvw6mr6k-python3.13-libvirt-11.5.0
  /nix/store/jcwjyj4q5mibsflng07vg4kmfmq0s9z6-python3.13-pygls-1.3.1
  /nix/store/xi85mdz1d7sxjrb6vm876p4xax36brwf-virt-manager-5.0.0
building '/nix/store/0d9xii930h0zfd4yzkhw7yzs8kqxwp51-etc-ssh-ssh_config.drv'...
copying path '/nix/store/m6iqxrsjdhpsb25cp37l7ayrkvw6mr6k-python3.13-libvirt-11.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8ns47cbdic2ywlgmnh6z46pfpqjgf6ls-libvirt-glib-5.0.0' from 'https://cache.nixos.org'...
building '/nix/store/jdzxxbn3zpw23zqh4xxvmxhv4yglp7zy-unit-libvirt-guests.service.drv'...
building '/nix/store/1ricfnwlf163gmzbcq9xzxpx0wqy0ja6-unit-virtlockd.service.drv'...
building '/nix/store/kxznhd6pnnvji432j09lydcf3fhdg9hw-unit-virtlogd.service.drv'...
copying path '/nix/store/8lskiy6lrhx3pdp1f853i668x78lmf35-hexdump-util-linux-minimal-2.41' from 'https://cache.nixos.org'...
building '/nix/store/w50bm5xwgcj5jiy02d89kry2932pymkk-hyprland-0.50.0+date=2025-08-15_edc473e.drv'...
building '/nix/store/7x0h79k6vw42ab3iy86inkxq25xkc9xs-unit-script-libvirtd-config-start.drv'...
building '/nix/store/1qc3632343csix1r312m779y4wkil2db-linux-6.16.1.tar.xz.drv'...
building '/nix/store/lpa7v4xqb37q64gljf62wr47qp0c4fzy-options.json.drv'...
copying path '/nix/store/89wyrbaj0h8wyj5svcv9vcshr7aqzzaw-docker-machine-kvm2-1.36.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jiadhn4kg8wpc7m9bj0ybxb11pd7qs40-nekoray-4.3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/ci7a9zdzvx2vp6hhmrgci94qpx17mn5a-auditable-cargo-1.88.0' from 'https://cache.nixos.org'...
building '/nix/store/xnbwh8rhc35hsndcvr6013p4h764v1yb-minikube-1.36.0.drv'...
copying path '/nix/store/jcwjyj4q5mibsflng07vg4kmfmq0s9z6-python3.13-pygls-1.3.1' from 'https://cache.nixos.org'...
building '/nix/store/lwpaf8wnqy3sjqrfcaj3aj9nw4bvnfr8-source.drv'...
building '/nix/store/sgs9ymd73bph0whrkr9slibsg5zx052d-python3-3.13.5-env.drv'...
building '/nix/store/7wmdqc4nwfdwfj0l4rb3dahlvna2mrym-source.drv'...
copying path '/nix/store/b1pqdsdq1xx1fddv2gjc2p7xjdwc4lgc-python3.13-flake8-7.3.0' from 'https://cache.nixos.org'...
building '/nix/store/4028iiihymva8fsf6ry8vvp2akxxa4sr-source.drv'...
building '/nix/store/nf8zzh3vkk9ii270a9zk00a4j0cc5g3p-unit-libvirtd-config.service.drv'...
building '/nix/store/ld099zlg4jr4p628xwn2znii01qs3429-nixos-configuration-reference-manpage.drv'...
building '/nix/store/i5iqv09cchgwp9v3w0p0lgy6fd16yzlm-nixos-manual-html.drv'...
building '/nix/store/29n2dq7mshsbarpmsd6xpdgdpc55q0b8-nginx-language-server-0.9.0.drv'...
copying path '/nix/store/xi85mdz1d7sxjrb6vm876p4xax36brwf-virt-manager-5.0.0' from 'https://cache.nixos.org'...
building '/nix/store/wlzgpimigl9151n5vbm5xzwwimwm7bqv-pythoncheck.sh.drv'...
building '/nix/store/xp96wz7s3cv7g4jsbg240b7f9kiawp92-pythoncheck.sh.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/4028iiihymva8fsf6ry8vvp2akxxa4sr-source.drv':
         specified: sha256-h6zj7X560YMnc4mPoRtpzTGcFWh+u7sQ1bc9iswOGb4=
            got:    sha256-MNFIyyJV2zfvhThHJXzSYkC2mYd5z6Q6qNbYJBhS2Vs=
error: 1 dependencies of derivation '/nix/store/hcpp10smjibabc2j2948di0v4i6zah2h-python3.13-ansible-compat-25.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b7q29czm6y4ws716c198y7iynmsfimlx-ansible-lint-25.7.0.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-minikube-1.36.0.drv-0/build/go-build2050800812": Directory not empty
error: 1 dependencies of derivation '/nix/store/3c0ijywz2ry13a0gqz8i6wkhbbawjv70-home-manager-path.drv' failed to build
building '/nix/store/shf9jphskf3fqcxnvjac04g0hmzkgzk3-pythoncheck.sh.drv'...
error: 1 dependencies of derivation '/nix/store/i720nlapbi4ydk9mz9jmw2pavpcrmdi0-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/863fabxw92kl7ksf2zbm664gs7amnkpp-unit-home-manager-karimi.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5adzb0milw27mpmfv6smv95g8mindf52-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6582n1qzkk40mf67wlckkkbffx4cv4sr-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wc4g15ria0yrslxmvhyvd72kbbb4m3m3-nixos-system-Karimihub-25.11.20250815.8cd124c.drv' failed to build
Traceback (most recent call last):
  File "/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 364, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 322, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<10 lines>...
        flake_common_flags=flake_common_flags,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 303, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<9 lines>...
        flake_common_flags=flake_common_flags,
    )
  File "/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 173, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 87, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/r7m449ryxw1zg178hn6fv79dmv1jk0k6-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos?submodules=1#nixosConfigurations."default".config.system.build.toplevel', '-v', '--no-link']' returned non-zero exit status
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.5e67e7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5npmqk0ivkbbnj6pnxmriwcjj4zgxygs-source`

### Notify maintainers

@dawidd6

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434027
