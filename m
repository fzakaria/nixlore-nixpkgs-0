From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsbrowser2: init at 2.0.10
Date: Thu, 16 Oct 2025 11:54:19 +0000
Message-ID: <450632.rc2435619411@nixpkgs.nixlore.dev>
In-Reply-To: <450632.patch.0c594d355cba@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev> <450632.patch.0c594d355cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632#discussion_r2435619411
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legendsbrowser2/package.nix b/pkgs/by-name/le/legendsbrowser2/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
> +  nix-update-script,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "legendsbrowser2";

For consistency, both pname and the attribute name should be `legendsbrowser2` or `legends-browser2`, having slightly different names can be a source of confusion.
