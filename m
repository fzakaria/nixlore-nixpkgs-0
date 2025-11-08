From: "Roverp1" <Roverp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] some-sass-language-server: init at 2.3.5
Date: Sat, 08 Nov 2025 14:26:55 +0000
Message-ID: <459753.rc2506953410@nixpkgs.nixlore.dev>
In-Reply-To: <459753.rc2506944578@nixpkgs.nixlore.dev>
References: <459753@nixpkgs.nixlore.dev> <459753.rc2506944578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459753#discussion_r2506953410
X-GitHub-Login: Roverp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Language server with advanced feature support for Scss and Sass files";
> +    homepage = "https://wkillerud.github.io/some-sass/";
> +    changelog = "https://github.com/wkillerud/some-sass/releases/tag/some-sass-language-server@${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

do i need to add myself to `maintainer-list.nix` first, or can i just add my username to the list?
