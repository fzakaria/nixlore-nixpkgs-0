From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 09:13:20 +0000
Message-ID: <453928.rc2447408260@nixpkgs.nixlore.dev>
In-Reply-To: <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.patch.cad32a24812b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447408260
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell -i python -p nix nixfmt-rfc-style 'python3.withPackages (pp: [ pp.requests ])'

**thought (non-blocking)**:

Is the issue that nixfmt is not in the path? I agree that it is difficult to see this problem, as I also use nixfmt in the global environment.
If we are able to use pure mode to run these update scripts, we might prevent this problem.
