From: "Kyesarri" <Kyesarri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.steam.enable: Not launching at all
Date: Tue, 30 Sep 2025 09:46:22 +0000
Message-ID: <447318.c3351018007@nixpkgs.nixlore.dev>
In-Reply-To: <447318@nixpkgs.nixlore.dev>
References: <447318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447318#issuecomment-3351018007
X-GitHub-Login: Kyesarri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I look to be having the same issue, possibly coming down to:
```
ldconfig -v | grep ':'

ldconfig: Path `/nix/store/*hash*-glibc-2.40-66/lib64' given more than once
(from <builtin>:0 and <builtin>:0)

ldconfig: Can't stat/nix/store/*hash*-glibc-2.40-66/libx32: No such file or directory

ldconfig: Can't create temporary cache file /nix/store/*hash*-glibc-2.40-66/etc/ld.so.cache~: Read-only file system
```
However its been some time since I've tried to launch steam so I'm unsure when this had become an issue on my systems, and even if these errors are the culprit here.
