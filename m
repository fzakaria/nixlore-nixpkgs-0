From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] COSMIC 1.12.0
Date: Mon, 30 Nov 2026 14:13:31 +0000
Message-ID: <594799.rc4740357093@nixpkgs.nixlore.dev>
In-Reply-To: <594799.patch.1c8bb0df3f58@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev> <594799.patch.1c8bb0df3f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799#discussion_r4740357093
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-launcher/package.nix b/pkgs/by-name/po/pop-launcher/package.nix
> @@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      libxkbcommon
>    ];

Also depends on `aws-lc` now.
