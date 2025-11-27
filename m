From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: update all packages
Date: Thu, 27 Nov 2025 16:31:52 +0000
Message-ID: <465376.r3516334498@nixpkgs.nixlore.dev>
In-Reply-To: <465376@nixpkgs.nixlore.dev>
References: <465376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465376#pullrequestreview-3516334498
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks for taking care of the dependency fixes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465376`
Commit: `8e25c539daa5628ebc3e4fd3fcea591cd5de46a8`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- k3s (k3s_1_34)
- k3s_1_31
- k3s_1_32
- k3s_1_33

:white_check_mark: x86_64-linux tests run:
```
/nix/store/vnxb9i00gzp56mhx6s163ddlqf99914y-vm-test-run-k3s-1.31.14+k3s1-airgap-images
/nix/store/lmvj2mvr1cgr166jr8865m5idp1l9lz2-vm-test-run-k3s-1.31.14+k3s1-auto-deploy
/nix/store/za9rgqf931p98ldsw7ixbr66fingrx8j-vm-test-run-k3s-1.31.14+k3s1-auto-deploy-helm
/nix/store/9b53wlcjvp3gc24q70939ga7inyw6arj-vm-test-run-k3s-1.31.14+k3s1-containerd-config
/nix/store/0aphwv87m9bnr4ca2mma3ghqpc8i7jhg-vm-test-run-k3s-1.31.14+k3s1-etcd
/nix/store/cb5rnb2h3nclvm46bn7v61rrr4rkc3ad-vm-test-run-k3s-1.31.14+k3s1-kubelet-config
/nix/store/vn71yh9s0yiqk5f8ffws0dc6ba98rrij-vm-test-run-k3s-1.31.14+k3s1-multi-node
/nix/store/zxjgma80aab47cis7g2ixfiswjzywsvj-vm-test-run-k3s-1.31.14+k3s1-single-node
/nix/store/ln52awsmyfnar6s8a9afmkzgsdcxdx5y-vm-test-run-k3s-1.32.10+k3s1-airgap-images
/nix/store/d5mcja8fl1gq0028f5zi8falv5bs9n5s-vm-test-run-k3s-1.32.10+k3s1-auto-deploy
/nix/store/g3s55sw7awfwgb66mli2kajcwy5gq5ir-vm-test-run-k3s-1.32.10+k3s1-auto-deploy-helm
/nix/store/bjgisvzw3ghrlnpp6jpm1aaaqsnibavk-vm-test-run-k3s-1.32.10+k3s1-containerd-config
/nix/store/49iwvnlcv306gdg1x9p1bdzxk99f28bf-vm-test-run-k3s-1.32.10+k3s1-etcd
/nix/store/vw3sy4v9izgkybpq14m1v07kgfm62vh6-vm-test-run-k3s-1.32.10+k3s1-kubelet-config
/nix/store/c3c9iaxp1rpwy13pglv9jcxggmrxqbfx-vm-test-run-k3s-1.32.10+k3s1-multi-node
/nix/store/4nk9myhsq2ks3ys20bs52ib9mm2hj79c-vm-test-run-k3s-1.32.10+k3s1-single-node
/nix/store/ddavzvxz8sv3mrpp4qf927rvg3ciwihj-vm-test-run-k3s-1.33.6+k3s1-airgap-images
/nix/store/p73y7c1bwl5hkr83sf06142is1lhx6rs-vm-test-run-k3s-1.33.6+k3s1-auto-deploy
/nix/store/kqpg0fwf5ifhffzc9ry1n7v2g31ychdg-vm-test-run-k3s-1.33.6+k3s1-auto-deploy-helm
/nix/store/6k0f6ikig8899wpk97idixpwriiaayc6-vm-test-run-k3s-1.33.6+k3s1-containerd-config
/nix/store/5fbpdrdzzfmqbbfs99gkddgpynyh1nj5-vm-test-run-k3s-1.33.6+k3s1-etcd
/nix/store/71zvpqlikvj8lvzjrsm8jqmq8myyw43w-vm-test-run-k3s-1.33.6+k3s1-kubelet-config
/nix/store/1srp2i5m6n3a9lj89gxbjf7bq6ij00hn-vm-test-run-k3s-1.33.6+k3s1-multi-node
/nix/store/gl85xl61ndgixd65hyjaznaqxg0simgc-vm-test-run-k3s-1.33.6+k3s1-single-node
/nix/store/mf4bvmvj8rjygjdpy3n2n6z7adr4na96-vm-test-run-k3s-1.34.2+k3s1-airgap-images
/nix/store/skv3w0zy1rmcd99rsaq6ii7qin8ryxa9-vm-test-run-k3s-1.34.2+k3s1-auto-deploy
/nix/store/1s7kw427d79g21c6pwcw10wmnvpyk20h-vm-test-run-k3s-1.34.2+k3s1-auto-deploy-helm
/nix/store/3kpxwwngxgnvdi4psg273ly2n576fkpk-vm-test-run-k3s-1.34.2+k3s1-containerd-config
/nix/store/kab56ddsvdvqmbgw7z1nw1hm7xwdwfy5-vm-test-run-k3s-1.34.2+k3s1-etcd
/nix/store/696lrpaks0rgp65r4ffwdb98nnpyn4d8-vm-test-run-k3s-1.34.2+k3s1-kubelet-config
/nix/store/wna4zxf2pcjbgns4n0c7rcm90zclar7h-vm-test-run-k3s-1.34.2+k3s1-multi-node
/nix/store/la7k251kiqy48lcc134c2xab20cjdnsi-vm-test-run-k3s-1.34.2+k3s1-single-node
```
---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- k3s
- k3s_1_31
- k3s_1_32
- k3s_1_33
- nixpkgs-manual

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
