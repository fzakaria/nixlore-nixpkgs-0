From: "master-hax" <master-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [nixos/config] update default channel option
Date: Wed, 26 Nov 2025 01:53:14 +0000
Message-ID: <464800.rc2562454474@nixpkgs.nixlore.dev>
In-Reply-To: <464800.rc2559457273@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev> <464800.rc2559457273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800#discussion_r2562454474
X-GitHub-Login: master-hax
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

just fyi the new strings include the channel name, whereas the old string was just the URL.

so we would also need to append ` nixos` to the old style string to make it compatible. i'm also a bit worried that this might confuse people.
