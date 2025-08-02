From: "sentientmonkey" <sentientmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker_28: 28.3.2 -> 28.3.3, docker_25: 25.0.11 -> 25.0.12
Date: Sat, 02 Aug 2025 23:20:09 +0000
Message-ID: <429659.c3146847993@nixpkgs.nixlore.dev>
In-Reply-To: <429659@nixpkgs.nixlore.dev>
References: <429659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429659#issuecomment-3146847993
X-GitHub-Login: sentientmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s would it also be possible to bump `contiainerd` to [v1.7.28](https://github.com/containerd/containerd/releases/tag/v1.7.28) as well in this PR? There are a number of go library updates there including golang.org/x/crypto that fix additional CVEs.

I can also make a new PR as well if it can't go in this one.
