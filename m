From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Sun, 21 Dec 2025 19:26:35 +0000
Message-ID: <473019.c3679316143@nixpkgs.nixlore.dev>
In-Reply-To: <473019@nixpkgs.nixlore.dev>
References: <473019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473019#issuecomment-3679316143
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only conflict seems to have been 88a9e6ab2a4ef9b83ade1783fbf5adf85276786e, tests ran fine:
```
/nix/store/v1pgl5lmv42j1g064ppsv1gcnjwhs603-vm-test-run-rke2-1.34.2+rke2r1-airgap-images
/nix/store/5n742f0yqn2kh22fcv94v6asi865s1dl-vm-test-run-rke2-1.34.2+rke2r1-auto-deploy
/nix/store/rzirgcgzdlqg7ya3m2spsb3ihyxdgv7n-vm-test-run-rke2-1.34.2+rke2r1-auto-deploy-helm
/nix/store/47r8xmcf00pgiywg17dmih1pbf642qdx-vm-test-run-rke2-1.34.2+rke2r1-containerd-config
/nix/store/djjg2h3wxsvs5pca1hzfpfhxagbmvp27-vm-test-run-rke2-1.34.2+rke2r1-etcd
/nix/store/gq66l5fy3fy069fwzgg7ylysssnzhmq8-vm-test-run-rke2-1.34.2+rke2r1-kubelet-config
/nix/store/j1y8ns8431ll8gj5rzmy4didn95x9gpi-vm-test-run-rke2-1.34.2+rke2r1-multi-node
/nix/store/g9zilhr0dr55s2ap192cximk6m0aas0p-vm-test-run-rke2-1.34.2+rke2r1-single-node
```
```
/nix/store/ksi98cb99vwnzk1ai3c7kr18m71vi6fn-vm-test-run-k3s-1.34.2+k3s1-airgap-images
/nix/store/qfcrvc41jz6m8pscyqblxs6qp3p45c5l-vm-test-run-k3s-1.34.2+k3s1-auto-deploy
/nix/store/5ikbgi7v2v0y3fwzqrpcij1i7hdvkkyn-vm-test-run-k3s-1.34.2+k3s1-auto-deploy-helm
/nix/store/xhmlp11pvnwzfcq3kg9b1vzg1xxgf13w-vm-test-run-k3s-1.34.2+k3s1-containerd-config
/nix/store/qr82phxqhp626r3c7yibgmvw0girbm6v-vm-test-run-k3s-1.34.2+k3s1-etcd
/nix/store/ccqh2m3wp5vbdjppajchvjl03yb29yg3-vm-test-run-k3s-1.34.2+k3s1-kubelet-config
/nix/store/326330amynf68vrp81k2dqyhh1x37wbb-vm-test-run-k3s-1.34.2+k3s1-multi-node
/nix/store/473ns0qa4ix4z0q3q6db505ay7cmk59l-vm-test-run-k3s-1.34.2+k3s1-single-node
```
