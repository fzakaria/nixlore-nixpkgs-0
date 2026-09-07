From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: use absolute path to hostname binary
Date: Mon, 07 Sep 2026 23:10:45 +0000
Message-ID: <527145.c5576529053@nixpkgs.nixlore.dev>
In-Reply-To: <527145@nixpkgs.nixlore.dev>
References: <527145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527145#issuecomment-5576529053
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is likely bikeshedding, but this is not the default variant on my system?

```shell
$ which hostname
/nix/store/pc05icyfwqmscj1jjjz4krp4y1zfqmmb-hostname-debian-3.25/bin/hostname

$ nix-locate --regex bin/hostname$
uutils-hostname.out                           1,130,072 x /nix/store/cvrn56rign0khh498zkv62aka4p7s1s2-uutils-hostname-0-unstable-2026-05-12/bin/hostname
uutils-coreutils-noprefix.out                         0 s /nix/store/jcnyb918yq47fqzkh7nb8z8p4zixsbsh-uutils-coreutils-0.10.0/bin/hostname
u-root-cmds.out                               1,674,960 x /nix/store/rvjd2ag483ssxch7dwc4g1dvq8zphkf1-u-root-0.16.0/bin/hostname
toybox.out                                            0 s /nix/store/gq3j5l90cxyfbjcim588m0ys3bhzg0ah-toybox-0.8.14/bin/hostname
freebsd.source.out                                    5 d /nix/store/rj4j5d63kczg9hlx0ddmhf5zhd3bcpmf-source/bin/hostname
net-tools.out                                    17,424 x /nix/store/0iqjk3709xhll40dba1r103x8n11ydc7-net-tools-2.10/bin/hostname
unixtools.net-tools.out                               0 s /nix/store/icwr1xkx1ibg7jqc7yxnk1hr3i1j29p7-net-tools-1003.1-2008/bin/hostname
inetutils.out                                    68,664 x /nix/store/vfqf1nrmmdph9n620c27h4mjkmkwcl8d-inetutils-2.7/bin/hostname
hostname.out                                          0 s /nix/store/xcrn57bxc48kyahhpmjhr05sfizs1dh3-hostname-hostname-debian-3.25/bin/hostname
hostname-debian.out                              30,528 x /nix/store/bl51z4y6lw33280dvy9sy0vcybcdc59h-hostname-debian-3.25/bin/hostname
openbsd.source.out                                    3 d /nix/store/9xhg7jznayla6hcbsyam9rjh852x26ab-cvs-export/bin/hostname
netbsd.source.out                                     3 d /nix/store/k2sl4knvf6qv31lzchazlbslsm3jzsgc-cvs-export/bin/hostname
busybox.out                                           0 s /nix/store/jaiaqzgdgriyqv6b630lk67lhff3ncv4-busybox-1.37.0/bin/hostname
minimal-bootstrap.coreutils.out                  74,156 x /nix/store/mr3ikv5qcbjs672v5fsyxhfa6vn0v8f5-bootstrap-coreutils-5.0/bin/hostname
```
