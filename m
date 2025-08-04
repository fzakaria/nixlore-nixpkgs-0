From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 15:42:56 +0000
Message-ID: <426493.rc2251870896@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247065725@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247065725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2251870896
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +            clientId = mkOption {
> +              type = types.str;
> +              description = "OAuth client ID";
> +            };
> +
> +            lifetime = mkOption {
> +              type = types.str;
> +              default = "24h";

opkssh [only supports a few values here](https://github.com/openpubkey/opkssh?tab=readme-ov-file#etcopkproviders), and the documentation generally uses `24h` as a default.

Do you think it makes sense to leave this empty and link out to the opkssh documentation instead?
