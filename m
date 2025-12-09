From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Tue, 09 Dec 2025 01:08:25 +0000
Message-ID: <469008.rc2600692715@nixpkgs.nixlore.dev>
In-Reply-To: <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev> <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#discussion_r2600692715
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ygege.nix b/nixos/modules/services/web-apps/ygege.nix
> @@ -0,0 +1,110 @@
> [...]
> +      environment = cfg.environment;
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "always";
> +
> +        DynamicUser = true;
> +        StateDirectory = "ygege";

`StateDirectoryMode` should also probably be set
