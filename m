From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtk: 0.30.0 -> 0.31.0
Date: Sat, 21 Mar 2026 21:05:06 +0000
Message-ID: <502024.c4104405216@nixpkgs.nixlore.dev>
In-Reply-To: <502024@nixpkgs.nixlore.dev>
References: <502024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502024#issuecomment-4104405216
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested on x86_64-linux:
```
$ nix-build -A rtk
/nix/store/v90y0w8wy9whpdn1196xnxd64g3l49kh-rtk-0.31.0
$ ./result/bin/rtk --version
rtk 0.31.0
```
