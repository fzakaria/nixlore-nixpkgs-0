From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 14:11:08 +0000
Message-ID: <545903.rc3699295295@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685657596@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685657596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3699295295
X-GitHub-Login: doronbehar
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

> I do not see much value in adding this line. Maybe remove it?

I too wasn't sure about that, and so I rephrased that sentence :).
