From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 12:25:04 +0000
Message-ID: <547493.rc3695598372@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3695510807@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3695510807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3695598372
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    inherit kjn-rust;
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/Yuki-bun/kenjutu/releases/tag/${src.tag}";
> +    description = "Track your code review progress hunk-by-hunk through history rewrites for jj users";
> +    homepage = "https://github.com/Yuki-bun/kenjutu/";
> +    hydraPlatforms = [ ];

Woops, that shouldn't have been part of that yank.

Removed, and rebased on latest master.
