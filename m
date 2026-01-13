From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyinfra: 3.4.1 -> 3.6
Date: Tue, 13 Jan 2026 16:39:41 +0000
Message-ID: <479736.c3745324064@nixpkgs.nixlore.dev>
In-Reply-To: <479736@nixpkgs.nixlore.dev>
References: <479736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479736#issuecomment-3745324064
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should drop pyinfra instead because it's broken on master and release-25.11?
```
Checking runtime dependencies for pyinfra-3.4.1-py2.py3-none-any.whl
  - paramiko<4,>=2.7 not satisfied by version 4.0.0
```
