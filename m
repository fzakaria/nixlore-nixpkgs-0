From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.python-jsonrpc-server: drop"
Date: Fri, 14 Nov 2025 04:12:47 +0000
Message-ID: <461423.rc2525680931@nixpkgs.nixlore.dev>
In-Reply-To: <461423.patch.61598767dbea@nixpkgs.nixlore.dev>
References: <461423@nixpkgs.nixlore.dev> <461423.patch.61598767dbea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461423#discussion_r2525680931
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pythonImportsCheck = [ "pyls_jsonrpc" ];
> +
> +  meta = with lib; {
> +    description = "Module for erver implementation of the JSON RPC 2.0 protocol";
> +    homepage = "https://github.com/palantir/python-jsonrpc-server";
> +    changelog = "https://github.com/palantir/python-jsonrpc-server/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mic92 ];

should @Mic92 be removed as maintainer?

he approved of removing it here: https://github.com/NixOS/nixpkgs/pull/460711#issuecomment-3526122537
