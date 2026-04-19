From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Sun, 19 Apr 2026 10:16:06 +0000
Message-ID: <493396.rc3106667778@nixpkgs.nixlore.dev>
In-Reply-To: <493396.rc2842896267@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.rc2842896267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r3106667778
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +      description = "Chrome enterprise policies written to managed policies JSON.";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc."opt/chrome/policies/managed/nixos.json".text =

Yes, I appreciate the review but please give the PR a try before reviewing.
