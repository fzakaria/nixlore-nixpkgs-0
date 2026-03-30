From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Mon, 30 Mar 2026 03:14:56 +0000
Message-ID: <504804.rc3007304498@nixpkgs.nixlore.dev>
In-Reply-To: <504804.patch.914a01ab1278@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.patch.914a01ab1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3007304498
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natto-py/default.nix b/pkgs/development/python-modules/natto-py/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pythonImportsCheck = [ "natto" ];
> +
> +  meta = {
> +    homepage = "https://github.com/buruzaemon/natto-py";
> +    changelog = "https://raw.githubusercontent.com/buruzaemon/natto-py/refs/tags/${version}/CHANGELOG";
> +    description = "natto-py combines the Python programming language with MeCab, the part-of-speech and morphological analyzer for the Japanese language.";
> +    license = lib.licenses.bsd2;
> +    maintainers = [ ];

add yourself
