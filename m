From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntsc-rs: init at 0.9.6
Date: Tue, 22 Sep 2026 07:08:56 +0000
Message-ID: <565615.rc4069208689@nixpkgs.nixlore.dev>
In-Reply-To: <565615.patch.99270164edb4@nixpkgs.nixlore.dev>
References: <565615@nixpkgs.nixlore.dev> <565615.patch.99270164edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565615#discussion_r4069208689
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntsc-rs/package.nix b/pkgs/by-name/nt/ntsc-rs/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ];
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ntsc-rs";
> +  version = "0.9.6";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion

```
`strictDeps` is enabled by default in `buildRustPackage`
