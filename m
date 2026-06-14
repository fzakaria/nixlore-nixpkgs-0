From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 10:40:09 +0000
Message-ID: <531542.rc3409401169@nixpkgs.nixlore.dev>
In-Reply-To: <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409401169
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  pythonImportsCheck = [ "lark_oapi" ];
> +
> +  meta = {
> +    description = "Larksuite development interface SDK";
> +    homepage = "https://github.com/larksuite/oapi-sdk-python";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

you must not submit packages without a maintainer. add yourself to `maintainers/maintainer-list` in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
