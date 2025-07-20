From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: modernize, update OctoPrint-FirmwareCheck version
Date: Sun, 20 Jul 2025 15:33:32 +0000
Message-ID: <426962.rc2217863580@nixpkgs.nixlore.dev>
In-Reply-To: <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
References: <426962@nixpkgs.nixlore.dev> <426962.patch.6a204cf0e717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426962#discussion_r2217863580
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
> @@ -15,63 +15,61 @@ let
> [...]
> +          build-system = with self; [ setuptools ];
> +
>            doCheck = false;
>          };
> -      })
>  
> -      # Built-in dependency
> -      (self: super: {

For some reason, all these overrides were in separate extensions, instead of being in one larger extension.
So I just put them in the same extension
