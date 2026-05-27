From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 21:14:00 +0000
Message-ID: <524984.rc3313879812@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3313653872@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3313653872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313879812
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/attention.nix b/pkgs/by-name/ze/zellij/plugins/rust/attention.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoHash = "sha256-kXBfhSrb0UQ6tmM7I9tmQOii1JPCYOS9rcRbse0i89Q=";
> +
> +  meta = {
> +    description = "Add notification icons to tab names when panes need attention";
> +    homepage = "https://github.com/KiryuuLight/zellij-attention";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ PerchunPak ];

Maintaining the package isn't that hard, I'd just merge PRs from @r-ryantm at this point. But I would appreciate any help
