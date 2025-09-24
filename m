From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Wed, 24 Sep 2025 16:47:17 +0000
Message-ID: <445168.c3329833659@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3329833659
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see it on the webpage, but when I do this:

```shell
git clone https://git.dpkg.org/cgit/dpkg/dpkg.git dpkg-deb-git
cd dpkg-deb-git
git checkout 1.21.22
ls scripts/t | grep -i buildtree
git ls-files | grep -i buildtree
```

There is nothing?
