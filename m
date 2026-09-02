From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 06:53:52 +0000
Message-ID: <558890.rc3911509770@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3911509770
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
> @@ -1,92 +0,0 @@
> [...]
> -  meta = {
> -    description = "Go implementation of TypeScript";
> -    homepage = "https://github.com/microsoft/typescript-go";
> -    changelog = "https://github.com/microsoft/typescript-go/releases/tag/typescript/v${finalAttrs.version}";
> -    license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [
> -      kachick
> -    ];

Did you intentionally remove the maintainers from the typescript-go package?
With this PR, both typescript and the migrated typescript-go package will have no maintainers.
