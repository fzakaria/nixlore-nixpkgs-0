From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-server: 6.19.2 -> 6.20.3
Date: Sun, 13 Sep 2026 19:59:32 +0000
Message-ID: <512249.c5655741215@nixpkgs.nixlore.dev>
In-Reply-To: <512249@nixpkgs.nixlore.dev>
References: <512249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512249#issuecomment-5655741215
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat unfortunately the PR does not fix the issue:
```
┃        > Checking runtime dependencies for devpi_server-6.20.3-py3-none-any.whl
┃        >   - setuptools<=81 not satisfied by version 83.0.0
```
devpi-server seems to require an older version of setuptools
