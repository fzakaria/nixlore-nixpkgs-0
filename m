From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddhx: init at 0.9.1
Date: Wed, 15 Oct 2025 11:13:28 +0000
Message-ID: <451641.rc2432167996@nixpkgs.nixlore.dev>
In-Reply-To: <451641.rc2430770208@nixpkgs.nixlore.dev>
References: <451641@nixpkgs.nixlore.dev> <451641.rc2430770208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451641#discussion_r2432167996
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

you're right sorry
