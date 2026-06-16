From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkslides: init at 2.0.18
Date: Tue, 16 Jun 2026 21:31:30 +0000
Message-ID: <532279.rc3424157410@nixpkgs.nixlore.dev>
In-Reply-To: <532279.patch.f3a80ee78ec6@nixpkgs.nixlore.dev>
References: <532279@nixpkgs.nixlore.dev> <532279.patch.f3a80ee78ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532279#discussion_r3424157410
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rich
> +    treelib
> +    types-beautifulsoup4
> +    types-markdown
> +  ];
> +
> +  meta = {
> +    description = "Build static HTML slideshow files from Markdown files.";

```suggestion
    description = "Build static HTML slideshow files from Markdown files";
```
