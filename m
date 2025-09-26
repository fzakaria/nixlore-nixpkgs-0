From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drgn: init at v0.0.32
Date: Fri, 26 Sep 2025 09:20:53 +0000
Message-ID: <446138.rc2381579246@nixpkgs.nixlore.dev>
In-Reply-To: <446138.patch.0a6aac5d568e@nixpkgs.nixlore.dev>
References: <446138@nixpkgs.nixlore.dev> <446138.patch.0a6aac5d568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446138#discussion_r2381579246
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drgn/package.nix b/pkgs/by-name/dr/drgn/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "drgn";
> +  version = "0.0.32";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "osandov";
> +    repo = "drgn";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
