From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 07:54:43 +0000
Message-ID: <524984.rc3316192733@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3313949948@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3313949948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3316192733
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
> @@ -27,6 +27,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/nim65s/jbz";
>      changelog = "https://github.com/nim65s/jbz/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ PerchunPak ];

I'd keep it a little more granular, given this: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561606122

So that then we could have people wanting to package their favourite zellij plugin can do that without needing to be added to the list of maintainers for all of them.
