From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stinkpot: init at 0.1.0
Date: Thu, 17 Sep 2026 14:57:27 +0000
Message-ID: <551548.rc4038297240@nixpkgs.nixlore.dev>
In-Reply-To: <551548.rc3770759226@nixpkgs.nixlore.dev>
References: <551548@nixpkgs.nixlore.dev> <551548.rc3770759226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551548#discussion_r4038297240
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stinkpot/package.nix b/pkgs/by-name/st/stinkpot/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildGoModule,
> +  fetchgit,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "stinkpot";
> +  version = "0.1.0";

Reverted this back to 0.1.0 since they added the tag as well
