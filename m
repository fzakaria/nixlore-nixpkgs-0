From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Tue, 27 Jan 2026 08:45:10 +0000
Message-ID: <481927.rc2730898730@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2720385096@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2720385096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2730898730
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,484 @@
> [...]
> +        }
> +
> +        ${cfg.package}/bin/pdfding-manage migrate
> +        ${cfg.package}/bin/pdfding-manage clean_up
> +      '';
> +
> +      script = ''
> +        ${loadCreds}

Sure, I guess we can keep it, then, if there isn't a better way to do this.
