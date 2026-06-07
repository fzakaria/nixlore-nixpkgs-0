From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove maintainers with deleted GitHub accounts
Date: Sun, 07 Jun 2026 18:11:23 +0000
Message-ID: <529195.rc3369847671@nixpkgs.nixlore.dev>
In-Reply-To: <529195.patch.79abb5fdca91@nixpkgs.nixlore.dev>
References: <529195@nixpkgs.nixlore.dev> <529195.patch.79abb5fdca91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529195#discussion_r3369847671
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncrclone/package.nix b/pkgs/by-name/sy/syncrclone/package.nix
> @@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      changelog = "https://github.com/Jwink3101/syncrclone/blob/${finalAttrs.src.rev}/docs/changelog.md";
>      sourceProvenance = with lib.sourceTypes; [ fromSource ];
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ prominentretail ];
> +    maintainers = with lib.maintainers; [ ];

needs treefmt polish (`nixf-diagnose` to be specific)
