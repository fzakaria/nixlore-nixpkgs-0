From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Tue, 19 Aug 2025 19:18:52 +0000
Message-ID: <435067.c3201937350@nixpkgs.nixlore.dev>
In-Reply-To: <435067@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#issuecomment-3201937350
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyside users to check whether they need webengine:

- [x] /nix/store/ic6mi0q0fmhvbc3amrgy769v167w00ak-python3.12-magicgui-0.10.1.drv x86_64-linux
- [x] /nix/store/md28w1pdwv04f0bg5c8lk42cycaspvzs-renderdoc-1.39.drv x86_64-linux
- [x] /nix/store/9b1scy06757n57w4jca0wf62b7qbsppw-kohighlights-2.3.1.0.drv x86_64-linux
- [x] /nix/store/vpxjbn5hx0ajgz6whnl98izsvdd8mc8j-patray-0.1.2.drv x86_64-linux
- [ ] ~~/nix/store/57cvbw7awqwd1kiwl9x0d88yw5rxk6xa-pyside2-tools-5.15.17.drv x86_64-linux~~
- [ ] ~~/nix/store/8v3110szdj9k4v4rzqdfrn2nia4n53pa-rcu-4.0.24.drv x86_64-linux~~ ??? no source available
- [x] /nix/store/5m2ah799qh8xhxz6h0y2sc2zsy0bcy8y-sl1-to-photon-0.1.3+.drv x86_64-linux
- [x] /nix/store/hmaaj185500a843ijzgdlbcrpp1a3jqc-python3.12-napari-0.6.2.drv x86_64-linux
- [x] /nix/store/bf3yqrqqc2pz4v5mxis61sn7whmahkwc-python3.12-napari-npe2-0.7.8.drv x86_64-linux
- [x] /nix/store/lqdl2r921fv3b6hn0dp559xkmqxgy77b-shadps4-0.10.0.drv x86_64-linux

None need webengine. Can't check rcu and pyside tools doesn't matter.
