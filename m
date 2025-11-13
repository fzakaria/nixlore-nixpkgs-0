From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use: init at 7.5.0
Date: Thu, 13 Nov 2025 22:01:30 +0000
Message-ID: <460059.rc2525071670@nixpkgs.nixlore.dev>
In-Reply-To: <460059.patch.030cbe7e6bd1@nixpkgs.nixlore.dev>
References: <460059@nixpkgs.nixlore.dev> <460059.patch.030cbe7e6bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460059#discussion_r2525071670
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/use/package.nix b/pkgs/by-name/us/use/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = use;
> +      command = "use -V";
> +    };

can't we just use versionCheckHook?
