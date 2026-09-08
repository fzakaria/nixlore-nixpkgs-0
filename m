From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chasquid: init at 1.19.0
Date: Tue, 08 Sep 2026 14:29:46 +0000
Message-ID: <561077.rc3958971530@nixpkgs.nixlore.dev>
In-Reply-To: <561077.rc3953739726@nixpkgs.nixlore.dev>
References: <561077@nixpkgs.nixlore.dev> <561077.rc3953739726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561077#discussion_r3958971530
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasquid/package.nix b/pkgs/by-name/ch/chasquid/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "chasquid";
> +  version = "1.18.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "albertito";
> +    repo = "chasquid";
> +    rev = "v${finalAttrs.version}";

Done in f541787ed402e8540c35660e4b894098b12bf2e9!
