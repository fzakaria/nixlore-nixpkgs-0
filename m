From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elk: init at 1.0.1; nixos/elk: init
Date: Tue, 22 Sep 2026 14:37:48 +0000
Message-ID: <557977.rc4072881083@nixpkgs.nixlore.dev>
In-Reply-To: <557977.patch.af7d4e258350@nixpkgs.nixlore.dev>
References: <557977@nixpkgs.nixlore.dev> <557977.patch.af7d4e258350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557977#discussion_r4072881083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elk/package.nix b/pkgs/by-name/el/elk/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests = {
> +      inherit (nixosTests) elk-zone;
> +    };
> +  };
> +
> +  meta = {
> +    description = "A nimble Mastodon web client";

```suggestion
    description = "Nimble Mastodon web client";
```
