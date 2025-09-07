From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webauthn: 2.6.0 -> 2.7.0
Date: Sun, 07 Sep 2025 16:45:52 +0000
Message-ID: <440837.r3194519467@nixpkgs.nixlore.dev>
In-Reply-To: <440837@nixpkgs.nixlore.dev>
References: <440837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440837#pullrequestreview-3194519467
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`irrd` fails because `ariadne` fails:
```
┃        > Checking runtime dependencies for ariadne-0.0.1.dev0-py3-none-any.whl
┃        >   - graphql-core<3.2.6,>=3.2.0 not satisfied by version 3.2.6
```
This is also the case on `master`.

Reviewed-by: SandaruKasa <SandaruKasa@users.noreply.github.com>
