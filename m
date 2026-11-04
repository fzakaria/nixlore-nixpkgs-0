From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.arpscan_tracker: init at 2.1.8
Date: Wed, 04 Nov 2026 15:50:15 +0000
Message-ID: <582911.rc4469797086@nixpkgs.nixlore.dev>
In-Reply-To: <582911.rc4468584030@nixpkgs.nixlore.dev>
References: <582911@nixpkgs.nixlore.dev> <582911.rc4468584030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582911#discussion_r4469797086
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit owner;
> +    repo = "home-assistant-arpscan_tracker";
> +    tag = version;
> +    hash = "sha256-9WurVLLERUSo6guKJDWUQzkszvm9swmcqbYApdhgDFI=";
> +  };
> +
> +  dependencies = [
> +    home-assistant.python3Packages.scapy

Done.
