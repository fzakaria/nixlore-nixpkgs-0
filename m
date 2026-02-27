From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.15.1 -> 0.16.0
Date: Fri, 27 Feb 2026 10:34:40 +0000
Message-ID: <490175.c3972109620@nixpkgs.nixlore.dev>
In-Reply-To: <490175@nixpkgs.nixlore.dev>
References: <490175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490175#issuecomment-3972109620
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream tag seems to have been moved... So the hash is now out of date.

```
source> trying https://github.com/vllm-project/vllm/archive/refs/tags/v0.16.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
source> 100 27.75M   0 27.75M   0      0  1.96M      0           00:14          3.33M
source> unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/df01xikm5jcad3y11yp3y0jnabms42m4-source.drv':
         specified: sha256-bpYPRI2Setfozip3FzjAxLl9kzp+tAOpwCnZmz5Q1Hs=
            got:    sha256-7E67xVRlKmm+Hbp5nphhwH8SQC9LpCFNBfF2ZAOt79k=
```
