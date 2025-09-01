From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] slack: add prince213 to maintainers, clean up, 4.45.64 -> 4.45.69
Date: Mon, 01 Sep 2025 08:58:01 +0000
Message-ID: <438246.rc2313334948@nixpkgs.nixlore.dev>
In-Reply-To: <438246.patch.ec0c44f9c3f5@nixpkgs.nixlore.dev>
References: <438246@nixpkgs.nixlore.dev> <438246.patch.ec0c44f9c3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438246#discussion_r2313334948
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
> @@ -228,12 +228,12 @@ let
>  
>      nativeBuildInputs = [ undmg ];
>  
> -    sourceRoot = "Slack.app";
> +    sourceRoot = ".";

Can you comment on why this is necessary? Was the derivation missing some file?
