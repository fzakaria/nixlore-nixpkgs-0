From: "shaunren" <shaunren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyauth: init at 5.0.1
Date: Sat, 07 Mar 2026 17:16:26 +0000
Message-ID: <476356.rc2900094002@nixpkgs.nixlore.dev>
In-Reply-To: <476356.rc2896356720@nixpkgs.nixlore.dev>
References: <476356@nixpkgs.nixlore.dev> <476356.rc2896356720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476356#discussion_r2900094002
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -0,0 +1,246 @@
> [...]
> +      type = types.str;
> +      default = "tinyauth";
> +      description = "Group account under which Tinyauth runs.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [

Done.
