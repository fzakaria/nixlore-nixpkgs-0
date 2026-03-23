From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle-lsp-plugin: init at 0.3.8
Date: Mon, 23 Mar 2026 06:25:11 +0000
Message-ID: <502397.rc2973118089@nixpkgs.nixlore.dev>
In-Reply-To: <502397.rc2973071758@nixpkgs.nixlore.dev>
References: <502397@nixpkgs.nixlore.dev> <502397.rc2973071758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502397#discussion_r2973118089
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle-lsp-plugin/package.nix b/pkgs/by-name/so/souffle-lsp-plugin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    # Execute the lsp with a wrapped java
> +    makeWrapper "${jdk}/bin/java" $out/bin/souffle-lsp \
> +      --add-flags "-jar $out/share/java/Souffle_Ide_Plugin-1.0-SNAPSHOT.jar" \
> +      --set JAVA_HOME "${jdk}/lib/openjdk"
> +  '';
> +
> +  meta = {

I would suggest open an issue with the upstream for more clarification.  In the meanwhile, we should mark it as `unfree` for right now.
