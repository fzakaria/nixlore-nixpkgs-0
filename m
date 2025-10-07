From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferret: init at 0.18.1
Date: Tue, 07 Oct 2025 23:40:17 +0000
Message-ID: <436231.rc2412174671@nixpkgs.nixlore.dev>
In-Reply-To: <436231.patch.763cfd61a9f1@nixpkgs.nixlore.dev>
References: <436231@nixpkgs.nixlore.dev> <436231.patch.763cfd61a9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436231#discussion_r2412174671
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/ferret/package.nix b/pkgs/by-name/fe/ferret/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "MontFerret";
> +    repo = "ferret";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-LqXP4h9V4rPgzPt6UQ3XZ0/RFFuGvSdTu3UIDeXKcT4=";
> +  };
> +
> +  checkFlags = [
> +    # Uses a HTTP request to validate that an URL returns a response.

```suggestion
    # Uses an HTTP request to validate that a URL returns a response.
```
Grammar nitpick (sorry).
