From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydroxide: init module
Date: Thu, 09 Oct 2025 16:17:29 +0000
Message-ID: <444924.rc2417298356@nixpkgs.nixlore.dev>
In-Reply-To: <444924.rc2415697549@nixpkgs.nixlore.dev>
References: <444924@nixpkgs.nixlore.dev> <444924.rc2415697549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444924#discussion_r2417298356
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/hydroxide.nix b/nixos/modules/services/mail/hydroxide.nix
> @@ -0,0 +1,236 @@
> [...]
> +      };
> +      app-version = mkOption {
> +        type = types.str;
> +        default = "Other";
> +        description = ''
> +          ProtonMail application version.
> +        '';
> +      };

this is actually the client name, aka user-agent.  
it is internally refered to as `appVersion` in the API for some reason
