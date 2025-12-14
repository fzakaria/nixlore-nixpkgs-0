From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Sun, 14 Dec 2025 02:06:27 +0000
Message-ID: <460459.rc2616648355@nixpkgs.nixlore.dev>
In-Reply-To: <460459.patch.92efb4f1f5e1@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.patch.92efb4f1f5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r2616648355
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "1.0.0";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "SystemRDL";
> +    repo = "PeakRDL-cheader";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
