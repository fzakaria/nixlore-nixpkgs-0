From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesetter: 0.16.1 -> 0.16.5
Date: Mon, 26 Oct 2026 12:03:16 +0000
Message-ID: <577396.rc4376983469@nixpkgs.nixlore.dev>
In-Reply-To: <577396.patch.5ed91a0fb55e@nixpkgs.nixlore.dev>
References: <577396@nixpkgs.nixlore.dev> <577396.patch.5ed91a0fb55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577396#discussion_r4376983469
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
> @@ -60,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
>      rustc
>      shared-mime-info # update-mime-database
>      wrapGAppsHook4
> +  ]
> +  # Upstream does not install a desktop file on darwin, so the post-install

maybe reword comment, its not that it "doesnt install on darwin" but rather that it needs it on linux
