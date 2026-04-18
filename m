From: "chansuke" <chansuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: init at 3.8.3
Date: Sat, 18 Apr 2026 05:15:38 +0000
Message-ID: <474728.rc3104574656@nixpkgs.nixlore.dev>
In-Reply-To: <474728.rc3019381071@nixpkgs.nixlore.dev>
References: <474728@nixpkgs.nixlore.dev> <474728.rc3019381071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474728#discussion_r3104574656
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  pname = "cc-switch";
> +  version = "3.12.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "farion1231";
> +    repo = "cc-switch";
> +    rev = "v${version}";

@bryango 
Thank you so much for your comment! I updated to tag
