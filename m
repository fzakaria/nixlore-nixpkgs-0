From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogitproxy: init at 0-unstable-2026-11-21
Date: Tue, 24 Nov 2026 12:05:55 +0000
Message-ID: <563144.rc4679726312@nixpkgs.nixlore.dev>
In-Reply-To: <563144.patch.0908a850e99c@nixpkgs.nixlore.dev>
References: <563144@nixpkgs.nixlore.dev> <563144.patch.0908a850e99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563144#discussion_r4679726312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogitproxy/package.nix b/pkgs/by-name/ro/rogitproxy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    openssh
> +  ];
> +
> +  nativeCheckInputs = [
> +    gitMinimal
> +  ];

```suggestion
  nativeCheckInputs = [
    gitMinimal
    openssh
  ];
```
