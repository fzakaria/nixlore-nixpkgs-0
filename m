From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: patch for sysinfo redefinition under musl
Date: Sat, 23 Aug 2025 16:32:28 +0000
Message-ID: <436218.c3217157295@nixpkgs.nixlore.dev>
In-Reply-To: <436218@nixpkgs.nixlore.dev>
References: <436218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436218#issuecomment-3217157295
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this externally and found that in most cases the applications are wrong to include kernel.h outside of the kernel anyways, and this user (libbpf) specifically was using an outdated vendored version of netlink.h, which can be fixed by updating it.
