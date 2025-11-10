From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Mon, 10 Nov 2025 07:32:05 +0000
Message-ID: <460260.rc2509087167@nixpkgs.nixlore.dev>
In-Reply-To: <460260.rc2509064547@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev> <460260.rc2509064547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#discussion_r2509087167
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      "-lXcursor"
> +      "-lXinerama"
> +      "-lXrandr"
> +      "-lXrender"
> +      "-lXtst"
> +      "-lXdmcp"
> +    ]
> +  );

Standalone builds freeze without this. I should make a comment about this in the package.
