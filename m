From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoat-desktop: 1.4.2 -> 1.5.3
Date: Mon, 07 Sep 2026 21:10:17 +0000
Message-ID: <554689.rc3952614142@nixpkgs.nixlore.dev>
In-Reply-To: <554689.patch.91e868295ced@nixpkgs.nixlore.dev>
References: <554689@nixpkgs.nixlore.dev> <554689.patch.91e868295ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554689#discussion_r3952614142
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
Can you try that please?
