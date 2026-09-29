From: "sidkshatriya" <sidkshatriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Set HOME for unprivileged daemon
Date: Tue, 29 Sep 2026 06:10:33 +0000
Message-ID: <549175.c5884711700@nixpkgs.nixlore.dev>
In-Reply-To: <549175@nixpkgs.nixlore.dev>
References: <549175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549175#issuecomment-5884711700
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@artemist Thanks for your presentation on rootless daemon at NixCon and your blog [post](https://blog.obsidian.systems/rootless-nix-daemon/). 

Both were very interesting. So I tried this out on Nix 26.05 and got some issues -- others also ran into them as documented [here](https://discourse.nixos.org/t/rootless-nix-daemon/79266)

Should this commit be merged to nixos 26.05 branch for those trying out rootless nix-daemon ?
