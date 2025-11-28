From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: 9.95.0 -> 9.95.2; unbreak CI
Date: Fri, 28 Nov 2025 15:38:35 +0000
Message-ID: <465066.r3519389129@nixpkgs.nixlore.dev>
In-Reply-To: <465066@nixpkgs.nixlore.dev>
References: <465066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465066#pullrequestreview-3519389129
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For this version, you just need to include my patch:

```
patches = [
    (fetchpatch {
      name = "fix-darwin-build.patch";
      url = "https://github.com/OpenBoardView/OpenBoardView/commit/a1de2e5de908afd83eceed757260f6425314af2e.patch?full_index=1";
      hash = "sha256-DK+K4F0+QGqaoWCyc8AvuIsaiTCqhAG6AsTNg2hegh0=";
    })
  ];
```
