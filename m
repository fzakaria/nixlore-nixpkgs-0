From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtrack: 2025.1.86199 -> 2025.3.116116
Date: Mon, 16 Feb 2026 14:40:58 +0000
Message-ID: <480506.c3908852187@nixpkgs.nixlore.dev>
In-Reply-To: <480506@nixpkgs.nixlore.dev>
References: <480506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480506#issuecomment-3908852187
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, the build process needs some disk space and is slower than necessary because of runInLinuxVM (but it still worked fine on a Hetzner Cloud VM, so without kvm acceleration). If this becomes a serious problem, there is no reason we can't build a version of dockerTools.exportImage which works without a VM (by rsyncing the layers one-by-one).
