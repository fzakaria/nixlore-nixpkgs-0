From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add intel-ipsec-mb to dpdk
Date: Fri, 24 Oct 2025 11:05:48 +0000
Message-ID: <455170.c3442545867@nixpkgs.nixlore.dev>
In-Reply-To: <455170@nixpkgs.nixlore.dev>
References: <455170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455170#issuecomment-3442545867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine:

```
dpdk-x86_64-linux> building '/nix/store/dl309p55aj25b2b585bs00wlck78rk5m-dpdk-25.07.drv' on 'ssh-ng://nix@jamie'
dpdk-x86_64-linux> building '/nix/store/iggk65wniwii8270icjyvsg27h9dv8qp-dpdk-25.03.drv' on 'ssh-ng://nix@jamie'
dpdk-x86_64-linux> building '/nix/store/x8p9w4w3gyd8ayd6d8rfvpzs35rc5mmw-dpdk-25.07.drv' on 'ssh-ng://nix@jamie'
copying 0 paths
copying 2 paths
copying path '/nix/store/c3yaakg06ybfhlz06w3hfz9d5b4s176a-dpdk-25.07' from 'ssh-ng://nix@jamie'
copying path '/nix/store/wc0zgl24r71ygl6lrnpbnlf36ic04m3b-dpdk-25.07-doc' from 'ssh-ng://nix@jamie'
copying 0 paths
copying 1 paths
copying path '/nix/store/fnp475gg40nx5ghfzlg8mzlw4hpmslpq-dpdk-25.03' from 'ssh-ng://nix@jamie'
copying 0 paths
copying 2 paths
copying path '/nix/store/0prq4cwn8z273r8sq5k0xsk9dq2xjmdr-dpdk-25.07-doc' from 'ssh-ng://nix@jamie'
copying path '/nix/store/sx7nfsk4yvpag73zz87wr54p78i83q9p-dpdk-25.07' from 'ssh-ng://nix@jamie'
```
