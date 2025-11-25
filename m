From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Tue, 25 Nov 2025 14:07:13 +0000
Message-ID: <464800.rc2560123361@nixpkgs.nixlore.dev>
In-Reply-To: <464800.rc2559457273@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.rc2559457273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2560123361
X-GitHub-Login: acid-bong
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

also yeah, since it's a breaking change, it must be mentioned in release notes
