From: "terminalnode" <terminalnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Wed, 02 Dec 2026 08:19:04 +0000
Message-ID: <587729.rc4766585675@nixpkgs.nixlore.dev>
In-Reply-To: <587729.rc4567548023@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev> <587729.rc4567548023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729#discussion_r4766585675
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

Thanks!
