From: "ueueuoaix" <ueueuoaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 19:12:23 +0000
Message-ID: <447265.c3348668146@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3348668146
X-GitHub-Login: ueueuoaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux

```
error: builder for '/nix/store/a94427nzn9p4r5slxlxbm4rpkyszfqqp-claude-code-2.0.0.drv' failed with exit code 2;
       last 25 log lines:
       >           PosixPath('/nix/store/jwjq0fjgn7d00kswhaw2m8hbgws5vbi4-update-autotools-gnu-config-scripts-hook/lib'),
       >           PosixPath('/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh/lib'),
       >           PosixPath('/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh/lib'),
       >           PosixPath('/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh/lib'),
       >           PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
       >           PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
       >           PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
       >           PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
       >           PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
       >           PosixPath('/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh/lib'),
       >           PosixPath('/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh/lib'),
       >           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
       >           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
       >           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
       >           PosixPath('/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh/lib')],
       >  'paths': [PosixPath('/nix/store/63biq4hky3cgmn64v3q2f8cqcgygyaxb-claude-code-2.0.0')],
       >  'recursive': True,
       >  'runtime_dependencies': []}
       > setting interpreter of /nix/store/63biq4hky3cgmn64v3q2f8cqcgygyaxb-claude-code-2.0.0/bin/.claude-wrapped
       > searching for dependencies of /nix/store/63biq4hky3cgmn64v3q2f8cqcgygyaxb-claude-code-2.0.0/bin/.claude-wrapped
       > auto-patchelf: 0 dependencies could not be satisfied
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 2.0.0 in the output of the command /nix/store/63biq4hky3cgmn64v3q2f8cqcgygyaxb-claude-code-2.0.0/bin/claude --version
       > 1.2.19
       For full logs, run:
         nix log /nix/store/a94427nzn9p4r5slxlxbm4rpkyszfqqp-claude-code-2.0.0.drv
```
