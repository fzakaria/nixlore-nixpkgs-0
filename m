From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qb64pe: init at 4.2.0
Date: Thu, 22 Jan 2026 11:00:13 +0000
Message-ID: <464040.rc2716407510@nixpkgs.nixlore.dev>
In-Reply-To: <464040.patch.9b07a8499427@nixpkgs.nixlore.dev>
References: <464040@nixpkgs.nixlore.dev> <464040.patch.9b07a8499427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464040#discussion_r2716407510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qb64pe/package.nix b/pkgs/by-name/qb/qb64pe/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +          runHook postInstall
> +  '';
> +
> +  meta = rec {
> +    description = "Modern Cross-Platform BASIC compatible with QBasic and QuickBASIC 4.5";
> +    homepage = "https://www.qb64phoenix.com/";
> +    downloadPage = "https://github.com/QB64-Phoenix-Edition/QB64pe";
> +    changelog = "${downloadPage}/releases/tag/${src.tag}";

Please write out the URL.
