From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Thu, 15 Oct 2026 14:36:56 +0000
Message-ID: <445238.rc4284356661@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc3609481688@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc3609481688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r4284356661
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,270 @@
> [...]
> +    };
> +
> +    systemd.services.wanderer-web = {
> +      description = "wanderer web app";
> +      bindsTo = [ "wanderer.service" ];
> +      after = [
> +        "wanderer.service"
> +        "meilisearch.service"

done
