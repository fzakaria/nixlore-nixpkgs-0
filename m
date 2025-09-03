From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] slack: add prince213 to maintainers, clean up, 4.45.64 -> 4.45.69
Date: Wed, 03 Sep 2025 21:45:26 +0000
Message-ID: <438246.rc2320299436@nixpkgs.nixlore.dev>
In-Reply-To: <438246.rc2313334948@nixpkgs.nixlore.dev>
References: <438246@nixpkgs.nixlore.dev> <438246.rc2313334948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438246#discussion_r2320299436
X-GitHub-Login: Prince213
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

Not really.  Just that this seems to be more common: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2FsourceRoot+%3D+%22.%22%2F&type=code.
