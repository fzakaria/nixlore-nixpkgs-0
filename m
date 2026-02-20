From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cropgui: init at 0.9
Date: Fri, 20 Feb 2026 22:56:05 +0000
Message-ID: <492579.rc2835409133@nixpkgs.nixlore.dev>
In-Reply-To: <492579.patch.f7a26fa27a90@nixpkgs.nixlore.dev>
References: <492579@nixpkgs.nixlore.dev> <492579.patch.f7a26fa27a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492579#discussion_r2835409133
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cropgui/package.nix b/pkgs/by-name/cr/cropgui/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "jepler";
> +    repo = "cropgui";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-pmo36mWTwDzqE5osXUsM3YzOAPXewLjfrDHIg6hCYjY=";
> +  };
> +
> +  format = "other";

```suggestion
  pyproject = false;
```
