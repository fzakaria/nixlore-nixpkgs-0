From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.sonarsource.sonarlint-vscode: 4.27.0 -> 4.30.0
Date: Thu, 14 Aug 2025 17:20:11 +0000
Message-ID: <431452.c3189260918@nixpkgs.nixlore.dev>
In-Reply-To: <431452@nixpkgs.nixlore.dev>
References: <431452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431452#issuecomment-3189260918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing hash for aarch64-darwin:

```
error: hash mismatch in fixed-output derivation '/nix/store/l49h28salc8qh0rnhmsj7gyjjal2v08b-sonarsource-sonarlint-vscode.zip.drv':
         specified: sha256-pPdOIoPUteo9p3LMOp4P837pqJ1vZE1xqbRcDP+DhKw=
            got:    sha256-dngMfys/HfqDbZyRCmhBcZ13R5D2Xa7vlsMivBgw/ic=
```
