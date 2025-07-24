From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Thu, 24 Jul 2025 05:05:56 +0000
Message-ID: <427228.rc2227351297@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2227351297
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sncli/package.nix b/pkgs/by-name/sn/sncli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "sncli";
> +  version = "0.4.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "insanum";
> +    repo = "sncli";
> +    rev = "0.4.4";

```suggestion
    tag = "0.4.4";
```
