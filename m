From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai-{core,cli}: 1.15.23 -> 1.15.45
Date: Thu, 26 Nov 2026 13:12:56 +0000
Message-ID: <565450.rc4708840226@nixpkgs.nixlore.dev>
In-Reply-To: <565450.patch.20c8c67d2994@nixpkgs.nixlore.dev>
References: <565450@nixpkgs.nixlore.dev> <565450.patch.20c8c67d2994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565450#discussion_r4708840226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
