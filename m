From: "terminalnode" <terminalnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Sat, 14 Nov 2026 21:38:32 +0000
Message-ID: <587729.rc4575746551@nixpkgs.nixlore.dev>
In-Reply-To: <587729.rc4567548023@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev> <587729.rc4567548023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729#discussion_r4575746551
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

I looked into it a bit, and due to the partially closed source nature of the project I'm not sure that it's possible to build from scratch. Build files are referring to external repos which I'm guessing are closed source.

For my own participation in this: I'm not interested in creating or maintaining a version built from source myself, it seems too much of a hassle (if it's even possible). I would be open to renaming it `kotlin-lsp-bin` or something though.
