From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 07:37:38 +0000
Message-ID: <436160.rc2296549604@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296370938@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296370938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296549604
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    categories = [
> +      "Network"
> +      "GTK"
> +    ];
> +    startupNotify = true;
> +  };
> +
> +  nmgui = stdenv.mkDerivation rec {

Here are [rought 4300 examples](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22stdenv.mkDerivation%20(finalAttrs%3A%22&type=code ) :upside_down_face:
