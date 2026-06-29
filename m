From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Festival support with modules programs and service
Date: Mon, 29 Jun 2026 12:10:24 +0000
Message-ID: <536089.rc3491570235@nixpkgs.nixlore.dev>
In-Reply-To: <536089.rc3487939124@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev> <536089.rc3487939124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089#discussion_r3491570235
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/festival.nix b/nixos/modules/services/audio/festival.nix
> @@ -0,0 +1,151 @@
> [...]
> +    extraSiteInit = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = ''
> +        Extra Scheme expressions appended to {file}`siteinit.scm` for the server
> +        package. Evaluated after the port setting.
> +        Useful for access control variables such as `server_access_list`,
> +        `server_deny_list`, and `server_passwd`.

It is also not a real concern since Speech-dispatcher cannot connect to a Festival server with a password.
