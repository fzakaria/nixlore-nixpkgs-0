From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy to a safe default on AArch64
Date: Sun, 26 Apr 2026 18:49:38 +0000
Message-ID: <513672.c4322742494@nixpkgs.nixlore.dev>
In-Reply-To: <513672@nixpkgs.nixlore.dev>
References: <513672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513672#issuecomment-4322742494
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is possible by determining the correct value at build-time in a derivation, which has access to the kernel configfile. We can then add this to /etc/sysctl.d directly.
