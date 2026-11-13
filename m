From: "terminalnode" <terminalnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-lsp: init at 271.3588.0
Date: Fri, 13 Nov 2026 21:28:25 +0000
Message-ID: <587729.rc4568856282@nixpkgs.nixlore.dev>
In-Reply-To: <587729.rc4567548023@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev> <587729.rc4567548023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729#discussion_r4568856282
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

I could try it if that's preferable, is it? I didn't try to build it from scratch, but I think the build is quite heavy. It's based on Intellij + the Intellij Kotlin plugin, which is a very big project (but I guess you don't build all of IntelliJ to build it).
