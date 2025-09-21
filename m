From: "priyaananthasankar" <priyaananthasankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Sun, 21 Sep 2025 22:17:41 +0000
Message-ID: <443662.rc2366416726@nixpkgs.nixlore.dev>
In-Reply-To: <443662.rc2354464033@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.rc2354464033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2366416726
X-GitHub-Login: priyaananthasankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  checkFlags = [
> +    "-skip=TestAzure"
> +    "-skip=TestExecutor"
> +    "-skip=TestClient"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/aks-mcp $out/bin/aks-mcp-server

Done. I wanted to explicitly call it a server , but sticking to upstream makes sense.
