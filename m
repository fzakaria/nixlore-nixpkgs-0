From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Mon, 28 Sep 2026 03:36:40 +0000
Message-ID: <492094.rc4118345415@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc4115940639@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc4115940639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r4118345415
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "MorsMortium";
> +    repo = "GTK-NoCSD";
> +    rev = version;

Ok, finished. Thank you.
