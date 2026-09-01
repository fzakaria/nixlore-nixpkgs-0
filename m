From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 01 Sep 2026 18:36:35 +0000
Message-ID: <495731.rc3907187558@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3655510164@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3655510164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3907187558
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,439 @@
> [...]
> +
> +    environmentFile = mkOption {
> +      type = nullOr path;
> +      default = null;
> +      description = "Path to an environment file to load environment variables from.";
> +    };
> +
> +    config = mkOption {

I have changed the config option to settings.

I already do not define each option, the ones that I have defined are required by qbit-manage to run. If it is still too many I can remove some/all however that will cause qbit-manage crash instead of failing during nix evaluation. I'm not sure which is preffered in this case.
