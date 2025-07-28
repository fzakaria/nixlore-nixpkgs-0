From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: fixes
Date: Mon, 28 Jul 2025 19:08:59 +0000
Message-ID: <429160.rc2237617616@nixpkgs.nixlore.dev>
In-Reply-To: <429160.rc2237599554@nixpkgs.nixlore.dev>
References: <429160@nixpkgs.nixlore.dev> <429160.rc2237599554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429160#discussion_r2237617616
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -137,12 +142,14 @@ buildPythonPackage rec {
> [...]
> +
>    meta = {
>      description = "Industrial-strength Natural Language Processing (NLP)";
>      homepage = "https://github.com/explosion/spaCy";
>      changelog = "https://github.com/explosion/spaCy/releases/tag/release-v${version}";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.sarahec ];

Perhaps using `maintainers = with lib.maintainers; [ sarahec ];` but I have no strong opinion about it...
