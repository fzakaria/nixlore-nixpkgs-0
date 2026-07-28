From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:54 +0000
Message-ID: <504804.rc3668512204@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007304269@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007304269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668512204
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    export MECAB_CHARSET="utf8";
> +  '';
> +
> +  pythonImportsCheck = [ "natto" ];
> +
> +  meta = {
> +    homepage = "https://github.com/buruzaemon/natto-py";
> +    changelog = "https://raw.githubusercontent.com/buruzaemon/natto-py/refs/tags/${version}/CHANGELOG";

Applied (via `finalAttrs.src.tag`); URL verified 200.
