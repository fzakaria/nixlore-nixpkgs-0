From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpointHook: enter the build as nixbld instead of root
Date: Sun, 21 Dec 2025 16:38:23 +0000
Message-ID: <472796.c3679079517@nixpkgs.nixlore.dev>
In-Reply-To: <472796@nixpkgs.nixlore.dev>
References: <472796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472796#issuecomment-3679079517
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested. Works as expected:

```
[root@eliza:~]# sudo /nix/store/phqmsvx2hk10731pa2q7r1f3x8dyy2pz-attach/bin/attach 3288198
bash-5.3$ id
uid=1000(nixbld) gid=100(nixbld) groups=100(nixbld)
bash-5.3$
```
