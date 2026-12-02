From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Wed, 02 Dec 2026 06:02:19 +0000
Message-ID: <587729.rc4765418615@nixpkgs.nixlore.dev>
In-Reply-To: <587729.rc4567548023@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev> <587729.rc4567548023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729#discussion_r4765418615
X-GitHub-Login: evanwporter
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

I tried to add the needs review tag; sorry :(

You can post this on the discourse forum. I would review it further but I don't feel that I'm knowledgeable enough to do so
