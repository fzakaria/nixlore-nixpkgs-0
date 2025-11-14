From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v4l2loopback with testing kernel
Date: Fri, 14 Nov 2025 03:48:33 +0000
Message-ID: <453831.c3530712186@nixpkgs.nixlore.dev>
In-Reply-To: <453831@nixpkgs.nixlore.dev>
References: <453831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453831#issuecomment-3530712186
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 That doesn't really demonstrate anything as testing kernel modules are not built by hydra. (#48800)
Building `linuxPackages_testing.v4l2loopback` still fails on current `master` (964106ff5b8d0f5f466c45dd0f3e8e4b42749ab4)
