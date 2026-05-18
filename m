From: "CodeCorrupt" <CodeCorrupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chainctl: init at 0.2.416
Date: Mon, 18 May 2026 14:50:54 +0000
Message-ID: <519985.rc3259833101@nixpkgs.nixlore.dev>
In-Reply-To: <519985.rc3256876763@nixpkgs.nixlore.dev>
References: <519985@nixpkgs.nixlore.dev> <519985.rc3256876763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519985#discussion_r3259833101
X-GitHub-Login: CodeCorrupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chainctl.nix b/nixos/modules/programs/chainctl.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.chainctl;
> +in
> +{
> +  options.programs.chainctl = {

Totally understood, thanks for the feedback. Removed :+1:
