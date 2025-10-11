From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rich-presence-plex: init at version 2.16.0
Date: Sat, 11 Oct 2025 09:23:15 +0000
Message-ID: <444191.rc2422672056@nixpkgs.nixlore.dev>
In-Reply-To: <444191.patch.03ffc669d2d0@nixpkgs.nixlore.dev>
References: <444191@nixpkgs.nixlore.dev> <444191.patch.03ffc669d2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444191#discussion_r2422672056
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "phin05";
> +    repo = "discord-rich-presence-plex";
> +    tag = "v${version}";
> +    hash = "sha256-e1r0w72IOEY5XsjANkAHbfPYEf1B8n6KYVLMWFSLs0g=";
> +  };
> +
> +  dependencies = with python3Packages; [

This should go below `nativeBuildInputs`.
