From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeScope: allow overriding callPackage
Date: Tue, 17 Mar 2026 15:41:49 +0000
Message-ID: <500752.c4075955388@nixpkgs.nixlore.dev>
In-Reply-To: <500752@nixpkgs.nixlore.dev>
References: <500752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500752#issuecomment-4075955388
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilds are
```json
{
  "rebuildsByKernel": {
    "darwin": [
      "nixpkgs-manual",
      "tests.lib-tests"
    ],
    "linux": [
      "extra-container",
      "nixos-container",
      "nixos-install-tools",
      "nixpkgs-manual",
      "tests.lib-tests",
      "tests.nixos-functions.nixos-test"
    ]
  }
}
```
