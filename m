From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 29 Nov 2025 18:01:51 +0000
Message-ID: <462362.c3591839065@nixpkgs.nixlore.dev>
In-Reply-To: <462362@nixpkgs.nixlore.dev>
References: <462362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462362#issuecomment-3591839065
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is is currently breaking `samba4Full` package for me. Blocking me from upgrading from 25.05 to 25.11.


````
       > Successfully built aioquic-1.2.0-cp38-abi3-linux_x86_64.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aioquic-1.2.0-cp38-abi3-linux_x86_64.whl
       >   - cryptography>=42.0.0 not satisfied by version 40.0.1
       >   - pyopenssl>=24 not satisfied by version 23.1.1
       For full logs, run:
         nix log /nix/store/rxhidgspf86sjwd4lj35a294hfcf5asd-python3.11-aioquic-1.2.0.drv
error: Cannot build '/nix/store/p5hgvl9kngk3lpi0qh6axrrhzf35m5ry-python3.11-pproxy-2.7.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mrnpb3aiibz35vgb4kciwy14jlahzkii-python3.11-pproxy-2.7.9-dist
         /nix/store/sqdmcr64is1cbf4jzc4r58gi1hr0b146-python3.11-pproxy-2.7.9
error: Cannot build '/nix/store/9jfpns8017glx7m06i7x98almgh0c2f5-python3.11-httpcore-1.0.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jbq8qv8swvnnaj8x55m3m774l5qpnkxx-python3.11-httpcore-1.0.9
         /nix/store/qcdqyhw7vb2sx7grfdv120rszai5yyjm-python3.11-httpcore-1.0.9-dist
error: Cannot build '/nix/store/vq1v5qljm414xzkgnhv809gr0qby35mz-python3.11-httpx-0.28.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3l2lkal3gk0mvqwlbnq64ahqawhsdm06-python3.11-httpx-0.28.1
         /nix/store/pg02xgmajmn53wkw7gcl8h5ncfcxm951-python3.11-httpx-0.28.1-dist
error: Cannot build '/nix/store/1jxm2ym09igyq4rqvym4iwms2cs3gnhf-python3.11-proxy-py-2.4.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8cndsz2m7irlpj8wkw46qlp7i3zrmdrq-python3.11-proxy-py-2.4.10-dist
         /nix/store/mphnm2swhb9yvawhyw36jyy1bsgzbwgy-python3.11-proxy-py-2.4.10
error: Cannot build '/nix/store/67f706ws24rah03f939rmy7z1k828vvg-python3.11-aiohttp-3.13.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gxmwak6k2jmpxai2pi7h3g1jknksf28b-python3.11-aiohttp-3.13.2
         /nix/store/v5zlyvxhr68fcpwj23fwqbxdx28p5dbx-python3.11-aiohttp-3.13.2-dist
error: Cannot build '/nix/store/8krk1iignd5ciyddh5f29c7jmfx1xssy-python3.11-google-auth-2.41.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bf3npxvl8vzphii1l6ghsxvqvxqbzjk5-python3.11-google-auth-2.41.1
         /nix/store/ragjb4q5k8w6glp1pjmhi1wj6zy0ggfz-python3.11-google-auth-2.41.1-dist
error: Cannot build '/nix/store/s054ldfgv2219k6bsqksqiwx0irbcir7-python3-3.11.14-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xm715mx056x479bn0g6yqb4hnq6kzsf8-python3-3.11.14-env
error: Cannot build '/nix/store/y3nxgqz94zn0g98bsn4si16ns7n9lbqd-ceph-19.2.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5az2cxaixwsilyrarwynn7zkskqwk88w-ceph-19.2.3-doc
         /nix/store/hkc8nz95qan1ypis2hnb383j3gvq2w0w-ceph-19.2.3-lib
         /nix/store/ichbq8k9raprdffhffy9jw6sqylxlj5a-ceph-19.2.3-client
         /nix/store/lsr64di03aynzyfllrqrgj5wd3l3b55h-ceph-19.2.3-dev
         /nix/store/q1akjkpq18v3fv8yp0mwxpxw3larjkma-ceph-19.2.3
         /nix/store/qpalcx5anx96h4i485n4g2fq1fi893m3-ceph-19.2.3-man
error: Cannot build '/nix/store/mfgsfzjcg22ivips80905s6n9s495c7l-samba-4.22.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jqpz7w0x8705jjm4y2vj1ar072nkp9bn-samba-4.22.5
         /nix/store/xdli505j2851v47m6j1xb1xxaahl5pdy-samba-4.22.5-man
         /nix/store/yadj2gfcfpymwdrd3b6fhljqzxb51mpn-samba-4.22.5-dev
error: Cannot build '/nix/store/mfgsfzjcg22ivips80905s6n9s495c7l-samba-4.22.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jqpz7w0x8705jjm4y2vj1ar072nkp9bn-samba-4.22.5
         /nix/store/xdli505j2851v47m6j1xb1xxaahl5pdy-samba-4.22.5-man
         /nix/store/yadj2gfcfpymwdrd3b6fhljqzxb51mpn-samba-4.22.5-dev
error: Cannot build '/nix/store/p5dq6rhir74rlcl085ngbfh352ix44jf-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1w067fmyvcjvnjbzbacnib6gp3rdkamb-system-path
error: Cannot build '/nix/store/knssqkpq9mnfd5r5636kvfi5bjkjrb7l-unit-samba.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4yd7r3d8r29zwrn5h05ps1ppqgnl87mh-unit-samba.service
error: Cannot build '/nix/store/11hvd7zmng9jckxamq6jrpjas8xgizwc-nixos-system-nixos-pdc-25.11.20251128.ba9b83e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gfjybsaq4d1h5pgf2zaw25naf6477cqk-nixos-system-nixos-pdc-25.11.20251128.ba9b83e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."nixos-pdc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
````
