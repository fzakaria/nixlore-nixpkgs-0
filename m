From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 21:29:24 +0000
Message-ID: <481455.rc4530766122@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4491665361@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4491665361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4530766122
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoHash = "sha256-t+Ppfw+Zx1fXOksm9IXxrvR6Qoy9bhuEVGtcwrTwD00=";
> +  buildFeatures = [ "gui" ];
> +  cargoBuildFlags = [
> +    "--bin"
> +    "cfait"
> +    "--bin"
> +    "cfait-gui"
> +  ];

Hmm, I'm pretty sure this was required for some reasons but maybe that was a few cfait revisions back. Good catch, it is now removed.
