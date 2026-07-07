From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.modus-themes-exporter: init at 0-unstable-2026-04-24
Date: Tue, 07 Jul 2026 01:52:06 +0000
Message-ID: <539106.rc3533072106@nixpkgs.nixlore.dev>
In-Reply-To: <539106.rc3532965565@nixpkgs.nixlore.dev>
References: <539106@nixpkgs.nixlore.dev> <539106.rc3532965565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539106#discussion_r3533072106
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "modus-themes-exporter";
> +  version = "0-unstable-2026-04-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "protesilaos";
> +    repo = "modus-themes-exporter";
> +    rev = "a19c4b0f22d353afcd441fbbc6c0565858a86c9b";
> +    hash = "sha256-/PCCArQUV1uhhbOC3fqSuUkgDqc4+QlLubTtjx8/vGc=";

I sent Prot an e-mail asking if it is planned, I personally don't think it is, but I will let you know
