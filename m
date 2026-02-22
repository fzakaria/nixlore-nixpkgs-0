From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act3: init at 2.0.0
Date: Sun, 22 Feb 2026 17:43:22 +0000
Message-ID: <493037.rc2838306448@nixpkgs.nixlore.dev>
In-Reply-To: <493037.patch.0f3a90f851f5@nixpkgs.nixlore.dev>
References: <493037@nixpkgs.nixlore.dev> <493037.patch.0f3a90f851f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493037#discussion_r2838306448
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/act3/package.nix b/pkgs/by-name/ac/act3/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-GE9f4hm+R4G4NCqdPN6h5MTZqMVLkrdMnc20bOZGcu4=";
> +  };
> +
> +  vendorHash = "sha256-+WSWlmxQTryLrpeloYdupyMibsgFYpjSuDvW+if3IHE=";
> +
> +  meta = {
> +    description = "Glance at the last 3 runs of your GitHub Actions workflows";
> +    homepage = "https://tools.dhruvs.space/act3/";

```suggestion
    homepage = "https://tools.dhruvs.space/act3/";
    downloadPage = "https://github.com/dhth/act3";
```
not required, but would be a nice to have
