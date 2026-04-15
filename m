From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.6.3 -> 1.7.0
Date: Wed, 15 Apr 2026 20:02:03 +0000
Message-ID: <510277.c4255081334@nixpkgs.nixlore.dev>
In-Reply-To: <510277@nixpkgs.nixlore.dev>
References: <510277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510277#issuecomment-4255081334
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i cherry picked the commit to master
all tests passed
```console
$ nix build .#libbpf.tests.bpf .#libbpf.tests.knot-dns .#libbpf.tests.systemd .#libbpf.tests.tracee --no-link --print-out-paths
/nix/store/fj09bgxgb7cai07gfq4qs7qkrsgx2ql7-vm-test-run-bpf
/nix/store/5p6m11sav6r5gg6cn63lcjnrpm3n5py9-knot-dns-3.5.4-bin
/nix/store/1cm1mpvc73hlb121xnnn5rffq2j4mqv4-systemd-259.3-man
/nix/store/j43y3w57q1c1nfwnhw9zwa1yb7ylkjhn-systemd-259.3
/nix/store/sdqfl26j21a1269bjsyvha3c93xzaxcx-tracee-0.23.2
/nix/store/lqkkc78yhfq72w8dj0lfmj6jy51rb1pj-tracee-0.23.2-share
```
