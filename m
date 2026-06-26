From: "examosa" <examosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Fri, 26 Jun 2026 17:12:34 +0000
Message-ID: <450469.rc3482966679@nixpkgs.nixlore.dev>
In-Reply-To: <450469.rc3480677610@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.rc3480677610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r3482966679
X-GitHub-Login: examosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  preVersionCheck = ''
> +    versionCheckProgram=$(type -P echo)
> +    versionCheckProgramArg=$(head -n 1 CHANGELOG.md)
> +  '';
> +
> +  dontVersionCheck = lib.hasInfix "unstable" finalAttrs.version;
> +

Sure: [08a1749](https://github.com/NixOS/nixpkgs/compare/1ab990340..08a1749)
