From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sculpin: init at 3.3.1
Date: Thu, 23 Apr 2026 23:00:16 +0000
Message-ID: <476433.rc3134417033@nixpkgs.nixlore.dev>
In-Reply-To: <476433.patch.1a1799214f72@nixpkgs.nixlore.dev>
References: <476433@nixpkgs.nixlore.dev> <476433.patch.1a1799214f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476433#discussion_r3134417033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sculpin/package.nix b/pkgs/by-name/sc/sculpin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorHash = "sha256-N9UsSgGjRTrY2S2iUCwtQJbFZfvTod4+HkLjm4nXfJ8=";
> +
> +  meta = {
> +    description = "PHP static site generator";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/sculpin/sculpin";
> +    maintainers = with lib.maintainers; [ opdavies ];
> +    platforms = lib.platforms.all;

```suggestion
    inherit (php.meta) platforms;
```
