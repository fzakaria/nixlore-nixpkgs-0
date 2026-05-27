From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vinz: init at 1.0.0
Date: Wed, 27 May 2026 19:27:17 +0000
Message-ID: <524929.rc3313324821@nixpkgs.nixlore.dev>
In-Reply-To: <524929.patch.fe6a55fb7afe@nixpkgs.nixlore.dev>
References: <524929@nixpkgs.nixlore.dev> <524929.patch.fe6a55fb7afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524929#discussion_r3313324821
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinz/package.nix b/pkgs/by-name/vi/vinz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "2026-04-25";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "vinz-ux";
> +    repo = "VinZ";
> +    rev = "main";

You should pin to a specific commit.
And preferably to a tag.
