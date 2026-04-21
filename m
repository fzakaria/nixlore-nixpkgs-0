From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: add socketOpts and use for node-exporter & postfix-exporter
Date: Tue, 21 Apr 2026 08:53:06 +0000
Message-ID: <510391.c4287190647@nixpkgs.nixlore.dev>
In-Reply-To: <510391@nixpkgs.nixlore.dev>
References: <510391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510391#issuecomment-4287190647
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks IPv6 setups, you need to manually set `listenAddress = "[::]";` to have the socket listen on v6.
