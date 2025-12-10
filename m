From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Wed, 10 Dec 2025 17:19:11 +0000
Message-ID: <462164.c3638147080@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#issuecomment-3638147080
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All `fetchgit` tests work for me

```console
$ uname -srvm
Linux 6.12.61 #1-NixOS SMP PREEMPT_DYNAMIC Sat Dec  6 21:25:03 UTC 2025 x86_64
$ nix-build -A tests.fetchgit
/nix/store/hjl47ibyjmhssx5h5fz7mbr4kp5mq8rx-cached-prefetch-avoids-fetch
/nix/store/bzn7kpgp5nrh3qpi8mrv3wcd5ancb0i3-dumb-http-signed-tag-source-salted-frrbps6pb5ma
/nix/store/ixjz7yrjjx3h769visfdf6f7r1ggfzcw-fetchgit-fetch-tags-test-salted-qy34sli3ca6p
/nix/store/rvvpgsmdfbdpfd5i0kk6qrdb9riqqbqp-leave-git-nix-source-salted-gji5kbqr9lc7
/nix/store/5606zmpjmi0rmr9g0h1zkkmaly3mpnxk-nix-prefetch-git-no-add-path-salted-856qzn06dmv9
/nix/store/b13malg7mn85dh8fj30gcc5zj9pdvfim-fetchgit-with-rootdir-salted-mhpk1s5b7n0k
/nix/store/kplf4kyra8xys0x18drqgc0wsvk25ky4-simple-nix-source-salted-43n3dpf2xscw
/nix/store/669si5l2df70wlvx70g7wzdwsf6vmp1i-sparse-checkout-nix-source-salted-nhv8ysyb2sp2
/nix/store/4ix0n9c2rkafv8nv0b1b54f13pslh2rl-sparse-checkout-non-cone-nix-source-salted-mzpngdi1mrjb
/nix/store/850l0yz6jkskmmfrhqjhaahnqlgnih0l-submodule-deep-source-salted-8x19824dp9hi
/nix/store/wq9shxp27kna7ax4v9k27ihif39r1957-submodule-leave-git-source-salted-zhilb25nv208
/nix/store/9q9wwjvfm1dhv6kpgyld63nqr3pa7kgf-submodule-leave-git-deep-source-salted-szcgh95pji8l
/nix/store/jnf3myklw2fh3c04d968vqpf2mda0spr-submodule-simple-source-salted-n28mg6hsdmql
/nix/store/wkncrrinyhslm0003l992m1nxsv2libc-fetchgit-with-config-salted-139ixr5hl2xz
```
