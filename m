From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Tue, 25 Nov 2025 10:30:43 +0000
Message-ID: <464800.rc2559457273@nixpkgs.nixlore.dev>
In-Reply-To: <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.patch.0f01e16fe035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2559457273
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -68,11 +79,13 @@ in
>      };
>  
>      system = {
> -      defaultChannel = mkOption {
> +      defaultChannels = mkOption {

Should the old option not be aliased to this one with a warning? The alias could simply `lib.singleton` the value.
