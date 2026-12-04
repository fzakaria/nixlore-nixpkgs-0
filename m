From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel/common-config: fix build on i686
Date: Fri, 04 Dec 2026 12:23:40 +0000
Message-ID: <597165.c7411380756@nixpkgs.nixlore.dev>
In-Reply-To: <597165@nixpkgs.nixlore.dev>
References: <597165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597165#issuecomment-7411380756
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Outdated* Update: this change makes it go past the config and kernel compilation stages, but after that I get:
```
root module: hv_storvsc
modprobe: FATAL: Module hv_storvsc not found in directory /nix/store/p7g241m1sz87nxamgcwxhxdmr86v3w4l-linux-7.3.7-modules/lib/modules/7.3.7
```
While trying to build an installer image for i686
