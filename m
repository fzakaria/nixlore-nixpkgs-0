From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] some-sass-language-server: init at 2.3.5
Date: Sat, 08 Nov 2025 16:36:11 +0000
Message-ID: <459753.rc2507007575@nixpkgs.nixlore.dev>
In-Reply-To: <459753.rc2506944578@nixpkgs.nixlore.dev>
References: <459753@nixpkgs.nixlore.dev> <459753.rc2506944578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459753#discussion_r2507007575
X-GitHub-Login: acid-bong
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

this field must be a list of `lib.maintainers` variables (which are populated exactly from `maintainer-list.nix`), so the latter
