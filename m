From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Tue, 17 Nov 2026 09:01:28 +0000
Message-ID: <455683.rc4597371138@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc4578057928@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc4578057928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r4597371138
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  cubAssets = fetchFromGitHub {
> +    owner = "PixelGuys";
> +    repo = "Cubyz-Assets";
> +    tag = "0.3.6";

Good catch, thanks
Updated 👍
