From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddhx: init at 0.9.1
Date: Wed, 15 Oct 2025 03:48:17 +0000
Message-ID: <451641.rc2431031550@nixpkgs.nixlore.dev>
In-Reply-To: <451641.rc2430770208@nixpkgs.nixlore.dev>
References: <451641@nixpkgs.nixlore.dev> <451641.rc2430770208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451641#discussion_r2431031550
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddhx/package.nix b/pkgs/by-name/dd/ddhx/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ddhx -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  doCheck = true;

Not automatically: https://github.com/NixOS/nixpkgs/blob/40b6f24c11873437ae24237e72b5425d2e8d4ec0/pkgs/build-support/dlang/builddubpackage/default.nix#L52
