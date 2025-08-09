From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sat, 09 Aug 2025 16:47:43 +0000
Message-ID: <432183.rc2264851961@nixpkgs.nixlore.dev>
In-Reply-To: <432183.r3103135100@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.r3103135100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2264851961
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galaxy-dummy-service/package.nix b/pkgs/by-name/ga/galaxy-dummy-service/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    inherit (comet-gog.meta) changelog homepage license;
> +  }
> +  // {
> +    description = "A dummy Windows service for Galaxy64.dll";

```suggestion
    description = "Dummy Windows service for Galaxy64.dll";
```
Description can't start with an article.
