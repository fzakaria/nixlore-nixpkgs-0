From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add astm
Date: Sun, 16 Nov 2025 18:16:35 +0000
Message-ID: <462308.rc2532135677@nixpkgs.nixlore.dev>
In-Reply-To: <462308.patch.f6f453dc8580@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev> <462308.patch.f6f453dc8580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308#discussion_r2532135677
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Asset Manager (astm) is a asset manager to store components in your device kinda like a mini personal shadcn/ui.";
> +    homepage = "https://github.com/ritishDas/astm";
> +    license = lib.licenses.mit; # or whatever applies

```suggestion
    license = lib.licenses.mit;
```
