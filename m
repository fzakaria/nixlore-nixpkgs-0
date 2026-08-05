From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_goofcord:_2.2.1_=E2=86=92_2.3.0?=
Date: Wed, 05 Aug 2026 10:13:16 +0000
Message-ID: <549255.rc3719740567@nixpkgs.nixlore.dev>
In-Reply-To: <549255.rc3717121981@nixpkgs.nixlore.dev>
References: <549255@nixpkgs.nixlore.dev> <549255.rc3717121981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549255#discussion_r3719740567
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goofcord/venbind-addon.nix b/pkgs/by-name/go/goofcord/venbind-addon.nix
> @@ -13,20 +13,24 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "tuxinal";
> -    repo = "venbind";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-6gPyQ6JjqvM2AUuIxCfO0nOLJfyQTX5bbsbKDzlNSqo=";
> +    owner = "Milkshiift";
> +    repo = "goofbind";
> +    #tag = "v${finalAttrs.version}";

Yes. The goofbind repo doesn't have any tags yet. I commented out the tags part because I think the fork owner will release a tagged version later. I can remove it completely if needed.
