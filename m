From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Fri, 25 Sep 2026 16:54:35 +0000
Message-ID: <554009.rc4106750807@nixpkgs.nixlore.dev>
In-Reply-To: <554009.rc4106630592@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.rc4106630592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r4106750807
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,61 @@
> [...]
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = (
> +      [
> +        cfg.package
> +      ]
> +      ++ cfg.plugins

Good catch, this is unnecessary.
