From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: Drop hardcoded default secret
Date: Fri, 13 Feb 2026 20:39:46 +0000
Message-ID: <484374.rc2806005382@nixpkgs.nixlore.dev>
In-Reply-To: <484374.rc2751581512@nixpkgs.nixlore.dev>
References: <484374@nixpkgs.nixlore.dev> <484374.rc2751581512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484374#discussion_r2806005382
X-GitHub-Login: neobrain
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

Moved closer to the wording from the documentation rather than the one from the sample config, and also added the direct link to documentation.
