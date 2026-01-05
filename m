From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: init at 1.0.4
Date: Mon, 05 Jan 2026 14:19:23 +0000
Message-ID: <477142.rc2661669304@nixpkgs.nixlore.dev>
In-Reply-To: <477142.rc2661606772@nixpkgs.nixlore.dev>
References: <477142@nixpkgs.nixlore.dev> <477142.rc2661606772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477142#discussion_r2661669304
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      "-lXcursor"
> +      "-lXinerama"
> +      "-lXrandr"
> +      "-lXrender"
> +      "-lXtst"
> +      "-lXdmcp"
> +    ]
> +  );

At runtime, see: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20JUCE%20dlopen&type=code
