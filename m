From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.26 -> 2.0.27
Date: Sun, 26 Oct 2025 09:44:28 +0000
Message-ID: <455484.rc2463561060@nixpkgs.nixlore.dev>
In-Reply-To: <455484.patch.f91c5e3f4ff7@nixpkgs.nixlore.dev>
References: <455484@nixpkgs.nixlore.dev> <455484.patch.f91c5e3f4ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455484#discussion_r2463561060
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell --pure --keep NIX_PATH -i bash --packages nodejs nix-update git
> +#!nix-shell --pure --keep NIX_PATH -i bash --packages nodejs nix-update git cacert

I needed `cacert`, otherwise `npm` was suddenly hanging completely or failing with certificate errors
