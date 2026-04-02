From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ufbt: init at 0.2.6
Date: Thu, 02 Apr 2026 19:21:38 +0000
Message-ID: <504844.rc3029898504@nixpkgs.nixlore.dev>
In-Reply-To: <504844.rc3027625287@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev> <504844.rc3027625287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844#discussion_r3029898504
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix b/pkgs/by-name/uf/ufbt/ufbt-unwrapped.nix
> @@ -0,0 +1,33 @@
> [...]
> +  inherit version;
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "flipperdevices";
> +    repo = "flipperzero-ufbt";
> +    rev = "v${version}";

That's the "blessed" way how to do it in nixpkgs. Not sure whether there's a real benefit as in computation time or similar...
