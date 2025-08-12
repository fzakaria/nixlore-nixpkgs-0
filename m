From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empire-compiler: init at 0.3.3
Date: Tue, 12 Aug 2025 15:50:13 +0000
Message-ID: <432397.rc2270370756@nixpkgs.nixlore.dev>
In-Reply-To: <432397.rc2269798031@nixpkgs.nixlore.dev>
References: <432397@nixpkgs.nixlore.dev> <432397.rc2269798031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432397#discussion_r2270370756
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      package = finalAttrs.finalPackage;
> +      command = "EmpireCompiler --version";
> +      version = "${finalAttrs.version}";
> +    };
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/BC-SECURITY/Empire-Compiler";

done.
