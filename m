From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Sun, 16 Aug 2026 18:55:08 +0000
Message-ID: <532586.rc3792571171@nixpkgs.nixlore.dev>
In-Reply-To: <532586.rc3789677372@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.rc3789677372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3792571171
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
> @@ -0,0 +1,581 @@
> [...]
> +              `services.sure.redis.port` needs to be configured if `services.sure.redis.host` is not a unix socket.
> +            '';
> +          }
> +        ];
> +
> +        environment.systemPackages = [
> +          sureConsole
> +          sureRails

Yes, the one that's required is the Rails command. The other is just a convenient way to enter the Rails console. 

I also adopted this pattern from Darwitch, but I’ve removed it now.
