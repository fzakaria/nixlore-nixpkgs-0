From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins.room: init at 1.2.1
Date: Mon, 07 Sep 2026 15:07:23 +0000
Message-ID: <560732.rc3950923310@nixpkgs.nixlore.dev>
In-Reply-To: <560732.rc3950887232@nixpkgs.nixlore.dev>
References: <560732@nixpkgs.nixlore.dev> <560732.rc3950887232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560732#discussion_r3950923310
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/room.nix b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
> @@ -0,0 +1,27 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KHCt4U0uqK/qkTGq2/Jf5bqBBhVDqAgFh80RPpU/KY0=";
> +  };
> +
> +  cargoHash = "sha256-CtaMzE72YV/DPPhjxL6LCvA03J8MneSOnMdy4mkyXvE=";
> +
> +  meta = {
> +    description = "A Zellij plugin for quickly searching and switching between tabs";

I agree that there is no need to mention that it is a plugin since it is already under zellijPlugins.
Good point.
