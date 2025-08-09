From: "drew-council" <drew-council@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf-language-server: init at 0.1.1
Date: Sat, 09 Aug 2025 14:04:36 +0000
Message-ID: <430739.rc2264739319@nixpkgs.nixlore.dev>
In-Reply-To: <430739.rc2255779610@nixpkgs.nixlore.dev>
References: <430739@nixpkgs.nixlore.dev> <430739.rc2255779610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430739#discussion_r2264739319
X-GitHub-Login: drew-council
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protobuf-language-server/package.nix b/pkgs/by-name/pr/protobuf-language-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  # TestMethodsGen overwrites go-lsp/lsp/methods_gen.go with missing imports.
> +  # This causes other tests to break.
> +  checkFlags = [ "-skip=TestMethodsGen" ];
> +
> +  meta = {
> +    description = "Language server implementation for Google Protocol Buffers";
> +    homepage = "https://github.com/protocolbuffers/protobuf-language-server";

yep, fully messed up the link at some point my bad.
