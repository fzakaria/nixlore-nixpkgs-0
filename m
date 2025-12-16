From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Tue, 16 Dec 2025 01:54:10 +0000
Message-ID: <470593.rc2621475811@nixpkgs.nixlore.dev>
In-Reply-To: <470593.rc2617355007@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.rc2617355007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2621475811
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
> @@ -21,7 +23,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  buildInputs = [
> +    gopass
> +  ];

I’ve just understood what “Automatic Runtime Dependencies” are as described in Nix Pill 9. Thanks a lot for your explanation!
