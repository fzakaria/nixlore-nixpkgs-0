From: "terminalnode" <terminalnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Tue, 01 Dec 2026 17:04:49 +0000
Message-ID: <587729.rc4757868089@nixpkgs.nixlore.dev>
In-Reply-To: <587729.rc4567548023@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev> <587729.rc4567548023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729#discussion_r4757868089
X-GitHub-Login: terminalnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "--url"
> +      "https://github.com/Kotlin/kotlin-lsp"
> +      "--version-regex"
> +      "kotlin-lsp/v(.*)"
> +    ];
> +  };
> +
> +  dontBuild = true;

@evanwporter Sorry I don't know how reviews here work, but would you mind either responding, delegating or re-adding the needs reviewer tag?
