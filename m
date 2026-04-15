From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.26.1; python3Packages.leanclient: init at 0.9.4
Date: Wed, 15 Apr 2026 15:21:32 +0000
Message-ID: <510225.rc3087541595@nixpkgs.nixlore.dev>
In-Reply-To: <510225.rc3087537130@nixpkgs.nixlore.dev>
References: <510225@nixpkgs.nixlore.dev> <510225.rc3087537130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510225#discussion_r3087541595
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "leanclient";
> +  version = "0.9.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "oOo0oOo";
> +    repo = finalAttrs.pname;

From my experience, I don’t usually see this pattern much, so it’s better to keep it like this. (Other reviewers, please prove me wrong if I missed something.)
