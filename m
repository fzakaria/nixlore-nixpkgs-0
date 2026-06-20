From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lerobot: unbreak tests on darwin
Date: Sat, 20 Jun 2026 22:29:14 +0000
Message-ID: <533703.rc3447594992@nixpkgs.nixlore.dev>
In-Reply-To: <533703.patch.6226eebadf3c@nixpkgs.nixlore.dev>
References: <533703@nixpkgs.nixlore.dev> <533703.patch.6226eebadf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533703#discussion_r3447594992
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
