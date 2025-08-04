From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 15:53:27 +0000
Message-ID: <426493.rc2251893243@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247106871@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247106871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2251893243
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +    environment.etc."opk/auth_id" = {
> +      mode = "0640";
> +      user = cfg.user;
> +      group = cfg.group;
> +      source = authIdFile;
> +    };
> +  };
> +}

@johnrichardrinehart @sarcasticadmin would you like to be added as maintainers for this service as well?
