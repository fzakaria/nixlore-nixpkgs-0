From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{protoletariat,kicad-python}: fix build
Date: Mon, 09 Mar 2026 00:49:21 +0000
Message-ID: <498079.rc2902707536@nixpkgs.nixlore.dev>
In-Reply-To: <498079@nixpkgs.nixlore.dev>
References: <498079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498079#discussion_r2902707536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-protobuf-36/default.nix b/pkgs/development/python-modules/mypy-protobuf-36/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/nipunn1313/mypy-protobuf/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Generate mypy stub files from protobuf specs";
> +    homepage = "https://github.com/nipunn1313/mypy-protobuf";
> +    license = lib.licenses.asl20;
> +    mainProgram = "protoc-gen-mypy";
> +    maintainers = [ ];

This should be yourself.
