From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tun2proxy: 0.7.6 -> 0.7.14
Date: Wed, 03 Sep 2025 16:27:18 +0000
Message-ID: <439130.c3249943091@nixpkgs.nixlore.dev>
In-Reply-To: <439130@nixpkgs.nixlore.dev>
References: <439130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439130#issuecomment-3249943091
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Thanks for updating this 👍

The upstream is running `git rev-parse --short HEAD` to get the hash. It doesn't need to have all the zeros.

Right now it looks like this when I run the version:
```
tun2proxy 0.7.14 (000000000000000000000000000000000000000000000000000 2025-09-03 16:07:40)
```

The actual git commit hash is available in `.cargo_vcs_info.json`. but I think the zeros are fine.
