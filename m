From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu-mcp-server: init at 1.0.0
Date: Tue, 02 Jun 2026 09:36:52 +0000
Message-ID: <524062.rc3340169447@nixpkgs.nixlore.dev>
In-Reply-To: <524062.rc3335600828@nixpkgs.nixlore.dev>
References: <524062@nixpkgs.nixlore.dev> <524062.rc3335600828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524062#discussion_r3340169447
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -r dist node_modules $out/lib/opentofu-mcp-server/
> +    mkdir -p $out/bin
> +    makeWrapper ${nodejs}/bin/node $out/bin/opentofu-mcp-server \
> +      --add-flags "$out/lib/opentofu-mcp-server/dist/local.js"
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Done
