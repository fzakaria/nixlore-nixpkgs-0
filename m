From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual-image: 0.13.2 -> 0.14.1
Date: Mon, 05 Oct 2026 11:20:04 +0000
Message-ID: <570272.c5993395122@nixpkgs.nixlore.dev>
In-Reply-To: <570272@nixpkgs.nixlore.dev>
References: <570272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570272#issuecomment-5993395122
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sendspin failure is pre-existing. Building on master :
```
Checking runtime dependencies for sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1
```
Jiratui is indeed a regression (it builds fine on master) due to:
```
Checking runtime dependencies for jiratui-1.12.0-py3-none-any.whl
 - textual-image<0.14.0,>=0.13.2 not satisfied by version 0.14.1
```
