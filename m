From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-pass-cli: 2.7.0 -> 2.7.1
Date: Thu, 19 Nov 2026 09:08:22 +0000
Message-ID: <529921.rc4626520647@nixpkgs.nixlore.dev>
In-Reply-To: <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
References: <529921@nixpkgs.nixlore.dev> <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529921#discussion_r4626520647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -53,48 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
>      versionCheckHook
>    ];

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
