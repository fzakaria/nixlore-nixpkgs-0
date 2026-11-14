From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use mkEnableOption for nixos options that manually do basically the same
Date: Sat, 14 Nov 2026 12:19:09 +0000
Message-ID: <587816.c6877162680@nixpkgs.nixlore.dev>
In-Reply-To: <587816@nixpkgs.nixlore.dev>
References: <587816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587816#issuecomment-6877162680
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilds on x86_64-linux are
```json
{
  "added": [],
  "changed": [
    "nixos-install-tools.x86_64-linux",
    "release-checks",
    "tests.nixos-functions.nixos-test.x86_64-linux"
  ],
  "rebuilds": [
    "nixos-install-tools.x86_64-linux",
    "release-checks",
    "tests.nixos-functions.nixos-test.x86_64-linux"
  ],
  "removed": []
}
```
