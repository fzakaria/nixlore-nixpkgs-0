From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Thu, 07 Aug 2025 02:22:51 +0000
Message-ID: <431127.rc2258716637@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2255035551@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2255035551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2258716637
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = with finalAttrs; ''
> +    runHook preInstallCheck
> +
> +    $out/bin/${meta.mainProgram} -V | grep ${version}

https://raw.githubusercontent.com/NixOS/nixpkgs/master/doc/hooks/versionCheckHook.section.md
