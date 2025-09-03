From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn
Date: Wed, 03 Sep 2025 12:43:54 +0000
Message-ID: <439299.c3249098985@nixpkgs.nixlore.dev>
In-Reply-To: <439299@nixpkgs.nixlore.dev>
References: <439299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439299#issuecomment-3249098985
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmbearmf I still have this issue on nixos-unstable.

I have `openvpn` and `networkmanager-openvpn` in `environment.systemPackages`, no overrides for these.

I also have `awsvpnclient` from `github:ymatsiuk/awsvpnclient`, maybe that's the culprit? But there was no update from it in a while, what changed?
