From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Thu, 30 Jul 2026 19:29:29 +0000
Message-ID: <545903.rc3685657596@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3685657596
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,131 +913,127 @@ stdenv.mkDerivation {
> [...]
> +})
> +```
>  
> -    If present, it will be passed to the update script instead of the attribute path on which the package was discovered during Nixpkgs traversal.
> +#### Attribute Set
>  
> -  - `supportedFeatures` (optional)
> +Programs that find `passthru.updateScript` set to an attribute set, should respect these attributes:

I do not see much value in adding this line.  Maybe remove it?

I think the targeted readers of this doc are package maintainers who want to add a `meta.updateScript` to their package.  This line seems to target people who develop tools consuming `meta.updateScript`, so a bit offtopic?
