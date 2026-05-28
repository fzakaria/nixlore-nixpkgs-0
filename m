From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 08:59:45 +0000
Message-ID: <524984.rc3316561439@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3313949948@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3313949948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3316561439
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
> @@ -27,6 +27,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/nim65s/jbz";
>      changelog = "https://github.com/nim65s/jbz/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ PerchunPak ];

Wrapper doesn't override the list of maintainers, it only _adds_ us two to it

https://github.com/PerchunPak/nixpkgs/blob/4a5fa7c7301b182d9d19cdbf989ef73383839d55/pkgs/by-name/ze/zellij/plugins/default.nix#L48
