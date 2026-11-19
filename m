From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeons: 0.2.1 -> 0.2.4
Date: Thu, 19 Nov 2026 23:23:07 +0000
Message-ID: <590543.rc4636445444@nixpkgs.nixlore.dev>
In-Reply-To: <590543.rc4636377464@nixpkgs.nixlore.dev>
References: <590543@nixpkgs.nixlore.dev> <590543.rc4636377464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590543#discussion_r4636445444
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix

It's just to pass [this test](https://github.com/n0-computer/pigeons/blob/3a3641cf0c7cd9e99ee059988b8435895ff3f883/src/config.rs#L254).
`writableTmpDirAsHomeHook` isn't enough as the config file is still in `$NIX_BUILD_TOP`.

I'd prefer to disable the test than add more complexity. What do you think ?
