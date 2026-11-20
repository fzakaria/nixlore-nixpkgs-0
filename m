From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdp8: init at 8.0.1
Date: Fri, 20 Nov 2026 16:42:41 +0000
Message-ID: <478994.rc4645103476@nixpkgs.nixlore.dev>
In-Reply-To: <478994.rc4614830893@nixpkgs.nixlore.dev>
References: <478994@nixpkgs.nixlore.dev> <478994.rc4614830893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478994#discussion_r4645103476
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdp8/package.nix b/pkgs/by-name/cd/cdp8/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # file RPATH_CHANGE could not write new RPATH.
> +    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
> +  ];
> +
> +  meta = {
> +    description = "Large suite of command line programs for sound processing";
> +    homepage = "http://www.composersdesktop.com/";
> +    license = lib.licenses.lgpl2;

It's actually lib.licenses.lgpl21Plus, fixed!
