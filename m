From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-cli: init at 0.11.1
Date: Mon, 29 Jun 2026 13:51:29 +0000
Message-ID: <535157.rc3492191686@nixpkgs.nixlore.dev>
In-Reply-To: <535157.rc3490893489@nixpkgs.nixlore.dev>
References: <535157@nixpkgs.nixlore.dev> <535157.rc3490893489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535157#discussion_r3492191686
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    # Override kotlin toolchain launcher JVM.
> +    makeWrapper $out/share/kotlin-cli/bin/launcher.sh $out/bin/kotlin \
> +      --set KOTLIN_CLI_JAVA_HOME "${jdk25.home}"
> +
> +    runHook postInstall
> +  '';
> +

Added, and successfully updated to 0.11.1, thanks!
