From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appwrite-cli: init at 15.0.0
Date: Thu, 19 Mar 2026 12:22:07 +0000
Message-ID: <501038.rc2959688388@nixpkgs.nixlore.dev>
In-Reply-To: <501038.patch.d96e010bb5e5@nixpkgs.nixlore.dev>
References: <501038@nixpkgs.nixlore.dev> <501038.patch.d96e010bb5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501038#discussion_r2959688388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appwrite-cli/package.nix b/pkgs/by-name/ap/appwrite-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 $src $out/bin/appwrite
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "The Official Appwrite CLI";

```suggestion
    description = "Official Appwrite CLI";
```
