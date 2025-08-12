From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 03:42:04 +0000
Message-ID: <432872.rc2268502371@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.9c63d3e05291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268502371
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamdl/package.nix b/pkgs/by-name/ga/gamdl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  pname = "gamdl";
> +  version = "2.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "glomatico";
> +    repo = "gamdl";
> +    rev = "eab33bc02cc7c69e038426f0caa214fb1137bf04";
> +    sha256 = "sha256-8lFUoEVIKhnOay2xA9OhHRcpZti6D2oixyjEUELKNB8=";

```suggestion
    hash = "sha256-8lFUoEVIKhnOay2xA9OhHRcpZti6D2oixyjEUELKNB8=";
```
