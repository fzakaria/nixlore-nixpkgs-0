From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable MODULE_DECOMPRESS and fix out-of-tree module packages
Date: Fri, 07 Aug 2026 00:37:36 +0000
Message-ID: <549751.c5210424173@nixpkgs.nixlore.dev>
In-Reply-To: <549751@nixpkgs.nixlore.dev>
References: <549751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549751#issuecomment-5210424173
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ Working through the 93 packages that failed to build, but from the first few, they also appear to fail on master

Edit: After building all of those 93 failures above on this branch, the following are new failures that don't occur on master:
```
linuxKernel.packages.linux_6_1.rtl8192eu
linuxKernel.packages.linux_6_1.tbs
linuxKernel.packages.linux_6_12.tbs
linuxKernel.packages.linux_6_6.rtl8192eu
```

Edit: the remaining 4 builds that only fail on this branch are fixed
