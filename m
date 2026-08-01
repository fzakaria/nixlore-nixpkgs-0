From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 01 Aug 2026 22:15:55 +0000
Message-ID: <548235.rc3696779886@nixpkgs.nixlore.dev>
In-Reply-To: <548235.rc3696763049@nixpkgs.nixlore.dev>
References: <548235@nixpkgs.nixlore.dev> <548235.rc3696763049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548235#discussion_r3696779886
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack-term/package.nix b/pkgs/by-name/sl/slack-term/package.nix
> @@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
>    version = "0.5.0";
>  
>    src = fetchFromGitHub {
> -    owner = "erroneousboat";
> +    owner = "jpbruinsslot";
>      repo = "slack-term";
>      rev = "v${finalAttrs.version}";

i tested it :p
