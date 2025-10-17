From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famly-fetch: init at 0.3.0
Date: Fri, 17 Oct 2025 13:03:11 +0000
Message-ID: <452904.rc2439964135@nixpkgs.nixlore.dev>
In-Reply-To: <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
References: <452904@nixpkgs.nixlore.dev> <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452904#discussion_r2439964135
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/famly-fetch/package.nix b/pkgs/by-name/fa/famly-fetch/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "famly-fetch";
> +  version = "0.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jacobbunk";
> +    repo = "famly-fetch";
> +    rev = "v${version}";

`tag` is preferred
