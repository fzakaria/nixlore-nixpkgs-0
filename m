From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove deprecated options
Date: Mon, 24 Nov 2025 19:28:35 +0000
Message-ID: <454351.rc2557471089@nixpkgs.nixlore.dev>
In-Reply-To: <454351.rc2524018482@nixpkgs.nixlore.dev>
References: <454351@nixpkgs.nixlore.dev> <454351.rc2524018482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454351#discussion_r2557471089
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -18,52 +18,68 @@ let
> [...]
> +      "tridactyl"
> +    ] "Use `programs.firefox.nativeMessagingHosts.packages = [ pkgs.tridactyl-native ]` instead")
> +    (lib.mkRemovedOptionModule [
> +      "programs"
> +      "firefox"
> +      "nativeMessagingHosts"
> +      "ugetIntegrator"
> +    ] "Use `programs.firefox.nativeMessagingHosts.packages = [ pkgs.uget-integrator ]` instead")

Done
