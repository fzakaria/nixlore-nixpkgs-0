From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Sun, 21 Sep 2025 22:47:11 +0000
Message-ID: <443662.rc2366426379@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2366426379
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  vendorHash = "sha256-+T2g++tn7MNcWF9AIWdQY9JBU1CMbBuZZKbZQ5aAv7Y=";
> +
> +  subPackages = [ "cmd/aks-mcp" ];
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
