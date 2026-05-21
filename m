From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chronograph: init at 5.3.1
Date: Thu, 21 May 2026 02:11:16 +0000
Message-ID: <471063.rc3278231350@nixpkgs.nixlore.dev>
In-Reply-To: <471063.patch.c372186337a4@nixpkgs.nixlore.dev>
References: <471063@nixpkgs.nixlore.dev> <471063.patch.c372186337a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471063#discussion_r3278231350
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chronograph/package.nix b/pkgs/by-name/ch/chronograph/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(''${gappsWrapperArgs[@]})
> +  '';
> +
> +  meta = {
> +    description = "Sync lyrics of your loved songs";
> +    homepage = "https://github.com/Dzheremi2/Chronograph";

```suggestion
    homepage = "https://github.com/Dzheremi2/Chronograph";
    changelog = "https://github.com/Dzheremi2/Chronograph/releases/tag/${src.tag}"
```
