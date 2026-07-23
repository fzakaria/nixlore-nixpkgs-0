From: "linusammon" <linusammon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 17:42:38 +0000
Message-ID: <544908.rc3640178903@nixpkgs.nixlore.dev>
In-Reply-To: <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
References: <544908@nixpkgs.nixlore.dev> <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908#discussion_r3640178903
X-GitHub-Login: linusammon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +      "--version=unstable"
> +      "--version-regex"
> +      "v(5\\..*)"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Lightweight Wayland desktop shell and bar built on OpenGL ES";

nit: the official description was recently changed to "A sleek, customizable desktop shell crafted for Wayland."
