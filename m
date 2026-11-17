From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lorawan-connection: init at 1.3.2
Date: Tue, 17 Nov 2026 13:32:59 +0000
Message-ID: <589296.rc4600273055@nixpkgs.nixlore.dev>
In-Reply-To: <589296.patch.ebf6246a7bfd@nixpkgs.nixlore.dev>
References: <589296@nixpkgs.nixlore.dev> <589296.patch.ebf6246a7bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589296#discussion_r4600273055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1189,9 +1189,14 @@
> [...]
> -      ps: with ps; [
> +      ps:
> +      with ps;
> +      [
>          chirpstack-api
> -      ]; # missing inputs: lorawan-connection lorawan-connection
> +        lorawan-connection
> +        lorawan-connection

Should we dedupe those in the generation script?
