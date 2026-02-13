From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Fri, 13 Feb 2026 13:54:41 +0000
Message-ID: <484374.rc2804344658@nixpkgs.nixlore.dev>
In-Reply-To: <484374.rc2751581512@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev> <484374.rc2751581512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#discussion_r2804344658
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -876,13 +876,17 @@ in
>  
>              secret_key = mkOption {
>                description = ''
> -                Secret key used for signing. Please note that the contents of this option
> +                Secret key used for signing. Set this to a unique, random string in production.
> +                If you change it later you may need to re-encode secrets.

Let's keep the upstreaming wording then although I'm not sure I trust it.
Please mention that this is about data-source settings though as done in the upstrewam docs and link to that page.
