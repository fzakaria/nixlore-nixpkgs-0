From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.timegap: init
Date: Mon, 15 Dec 2025 02:14:42 +0000
Message-ID: <470880.rc2617746863@nixpkgs.nixlore.dev>
In-Reply-To: <470880.patch.64349502d06c@nixpkgs.nixlore.dev>
References: <470880@nixpkgs.nixlore.dev> <470880.patch.64349502d06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470880#discussion_r2617746863
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timegap/package.nix b/pkgs/by-name/ti/timegap/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +      "https://codeberg.org/sphi/timegap/archive/${finalAttrs.version}.tar.gz";
> +    hash = "sha256-aDLuxDWx5MIRJ7qIaJ5y4MYpToniy3xIvlISJtmBxUM=";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja ];
> +
> +  meta = {
> +    description = ''

Long description is expected to be put in `meta.longDescription`. Please place a brief description in this field.
