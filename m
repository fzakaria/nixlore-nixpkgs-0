From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:26:43 +0000
Message-ID: <574069.rc4326800632@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.1eafd34c734e@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.1eafd34c734e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326800632
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/app-proxy.nix b/nixos/modules/services/web-apps/fluxer/app-proxy.nix
> @@ -0,0 +1,52 @@
> [...]
> +        {
> +          enable = true;
> +          description = "Fluxer web app and edge proxy";
> +
> +          wantedBy = [ "fluxer.target" ];
> +          partOf = [ "fluxer.target" ];
> +          after = [
> +            "api.service"

should be `fluxer-api.service`
