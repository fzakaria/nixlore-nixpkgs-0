From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse-theme: init at 2.1.6
Date: Mon, 16 Mar 2026 21:45:37 +0000
Message-ID: <500520.rc2943140683@nixpkgs.nixlore.dev>
In-Reply-To: <500520.patch.09603857ce8b@nixpkgs.nixlore.dev>
References: <500520@nixpkgs.nixlore.dev> <500520.patch.09603857ce8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500520#discussion_r2943140683
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discourse-theme/package.nix b/pkgs/by-name/di/discourse-theme/package.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  bundlerApp,
> +  bundlerUpdateScript,
> +}:
> +
> +bundlerApp {
> +  pname = "discourse_theme";

Should this be `discourse_theme` as in upstream or `discourse-theme`, like the nixpkgs attribute name? (Or should the attribute name even follow upstream's naming with the underscore?)
