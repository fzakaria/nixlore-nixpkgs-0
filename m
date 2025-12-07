From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crash on start
Date: Sun, 07 Dec 2025 23:28:21 +0000
Message-ID: <465801.c3623768799@nixpkgs.nixlore.dev>
In-Reply-To: <465801@nixpkgs.nixlore.dev>
References: <465801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465801#issuecomment-3623768799
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, it's back. Yes, I do have `LD_LIBRARY_PATH` set, but it seems to be getting set automatically.

```
/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib:/nix/store/h987nkqyalnmrlp9k33hzcdc9vdalz9j-qtsvg-6.10.0/lib:/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0/lib:/nix/store/pkr8v6abdl7y49jw2z2i0w95zzdbsqar-qtwayland-6.10.0/lib:/nix/store/rz0lc8irp5knfzwakm86p3ifkflr1w1i-qtdeclarative-6.10.0/lib:/nix/store/y4cxchgai8fm5rw8z6lgfw80hv2342ws-qt5compat-6.10.0/lib:/nix/store/sk1nyvzlzffrmk2xmy14rswyafhp7bz8-wayland-1.24.0/lib:/nix/store/ya6bi510ykvkmciac53frcxiypdwsryn-qtkeychain-0.15.0/lib:/nix/store/a0rqhlppa1alsxw720dpz9fbbhs2d5bh-layer-shell-qt-6.5.1/lib:/nix/store/wj009bshj67pwpyn8n4gz0bq6x357c9m-minizip-1.3.1/lib:/nix/store/i9f1hrm21r70n7pa1smn98bsr1zy6adr-grpc-tools-1.13.0/lib:/nix/store/izjrnd79npwzbdcjiv0i36dcw3kigny9-protobuf-32.1/lib:/nix/store/nvf9kaarb9kqqdbygl9cbzhli1y8yjik-nodejs-22.20.0/lib:/nix/store/b7g86gjj4qdrhb572pyccdsfl3890swz-minizip-ng-4.0.9/lib:/nix/store/4k4h8lcxslhj4h2sv5wcryngyw49nzbw-cmark-gfm-0.29.0.gfm.13/lib:/nix/store/wf22v4pr5kaxk1www5haf8v7viq4z9j0-libqalculate-5.8.1/lib
```
