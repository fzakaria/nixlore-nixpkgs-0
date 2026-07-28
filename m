From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:41 +0000
Message-ID: <504804.rc3668510910@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007301813@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007301813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668510910
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      (lib.makeBinPath packagesToBinPath)
> +    ];
> +
> +  propagatedBuildInputs = lib.optionals japaneseSupport [ mecab ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.pytestCheckHook
> +    mecab

Removed — lute3 no longer references mecab anywhere; natto-py carries it.
