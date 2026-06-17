From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hooksmith: init at 1.13.0
Date: Wed, 17 Jun 2026 20:10:46 +0000
Message-ID: <530437.rc3431141744@nixpkgs.nixlore.dev>
In-Reply-To: <530437.patch.7d26498741f4@nixpkgs.nixlore.dev>
References: <530437@nixpkgs.nixlore.dev> <530437.patch.7d26498741f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530437#discussion_r3431141744
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hooksmith/package.nix b/pkgs/by-name/ho/hooksmith/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-h0kzRDC5W6L/oLllTneKlGbmXxA0tQjmLNdNUesbpHw=";
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Trivial git hook management tool";
> +    homepage = "https://github.com/TomPlanche/hooksmith";
> +    changelog = "https://github.com/TomPlanche/hooksmith/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/TomPlanche/hooksmith/releases/tag/${finalAttrs.src.tag}";
```
