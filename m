From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nebula-lighthouse-service: init at 2.0.0
Date: Sat, 25 Oct 2025 01:39:37 +0000
Message-ID: <454855.rc2462337222@nixpkgs.nixlore.dev>
In-Reply-To: <454855.patch.8f7faf939af0@nixpkgs.nixlore.dev>
References: <454855@nixpkgs.nixlore.dev> <454855.patch.8f7faf939af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454855#discussion_r2462337222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula-lighthouse-service/package.nix b/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "nebula-lighthouse-service";
> +  version = "v2.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "manuels";
> +    repo = "nebula-lighthouse-service";
> +    rev = version;

```suggestion
    tag = "v${version}";
```
