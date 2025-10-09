From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Thu, 09 Oct 2025 18:07:03 +0000
Message-ID: <448928.rc2417576573@nixpkgs.nixlore.dev>
In-Reply-To: <448928.patch.4e10cdbaa495@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev> <448928.patch.4e10cdbaa495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#discussion_r2417576573
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -2,64 +2,105 @@
> [...]
>    intltool,
>    fontconfig,
>    libzip,
>    zip,
>    zlib,
> +  glm,
> +  cxxtest,
> +  help2man,

Please sort these into the rest of the list or add a comment above such as `# testing`. If you add the comment, split up the rest of the list in the same way.
