From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: add matrix team to maintainers
Date: Tue, 30 Jun 2026 21:38:31 +0000
Message-ID: <536915.rc3501982444@nixpkgs.nixlore.dev>
In-Reply-To: <536915.patch.0e8889de25fa@nixpkgs.nixlore.dev>
References: <536915@nixpkgs.nixlore.dev> <536915.patch.0e8889de25fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536915#discussion_r3501982444
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -113,7 +113,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/element-hq/matrix-authentication-service";
>      changelog = "https://github.com/element-hq/matrix-authentication-service/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.agpl3Only;
> -    maintainers = with lib.maintainers; [ teutat3s ];
> +    maintainers = lib.teams.matrix.members;

Aren't we supposed to use the `teams`-field here?
