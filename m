From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pandoc: init at 0.10.5
Date: Sun, 05 Oct 2025 01:20:50 +0000
Message-ID: <448587.rc2404229207@nixpkgs.nixlore.dev>
In-Reply-To: <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
References: <448587@nixpkgs.nixlore.dev> <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448587#discussion_r2404229207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  self = rustPlatform.buildRustPackage {
> +    pname = "mdbook-pandoc";
> +    version = "0.10.5";
> +
> +    src = fetchFromGitHub {
> +      owner = "max-heller";
> +      repo = "mdbook-pandoc";
> +      rev = "v${self.version}";

We should use tag = here
