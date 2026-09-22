From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntsc-rs: init at 0.9.6
Date: Tue, 22 Sep 2026 05:55:35 +0000
Message-ID: <565615.rc4068812425@nixpkgs.nixlore.dev>
In-Reply-To: <565615.patch.99270164edb4@nixpkgs.nixlore.dev>
References: <565615@nixpkgs.nixlore.dev> <565615.patch.99270164edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565615#discussion_r4068812425
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntsc-rs/package.nix b/pkgs/by-name/nt/ntsc-rs/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Analog video and VHS effect for images and videos";
> +    homepage = "https://ntsc.rs/";
> +    changelog = "https://github.com/valadaptive/ntsc-rs/releases/tag/v${finalAttrs.version}";

Same here.
