From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Sun, 14 Dec 2025 02:08:23 +0000
Message-ID: <460459.rc2616648857@nixpkgs.nixlore.dev>
In-Reply-To: <460459.patch.2da043b95f41@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.patch.2da043b95f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r2616648857
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-markdown-table/default.nix b/pkgs/development/python-modules/py-markdown-table/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.3.0";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "hvalev";
> +    repo = "py-markdown-table";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
