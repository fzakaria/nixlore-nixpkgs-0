From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddhx: init at 0.9.1
Date: Tue, 14 Oct 2025 23:51:08 +0000
Message-ID: <451641.rc2430770208@nixpkgs.nixlore.dev>
In-Reply-To: <451641.patch.39c57f5a0c7c@nixpkgs.nixlore.dev>
References: <451641@nixpkgs.nixlore.dev> <451641.patch.39c57f5a0c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451641#discussion_r2430770208
X-GitHub-Login: koibtw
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

```suggestion
```
true by default
