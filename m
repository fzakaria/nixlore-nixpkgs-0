From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eon: init at 0.2.0
Date: Sat, 02 Aug 2025 03:16:54 +0000
Message-ID: <430272.rc2249099063@nixpkgs.nixlore.dev>
In-Reply-To: <430272.patch.5a7caa466510@nixpkgs.nixlore.dev>
References: <430272@nixpkgs.nixlore.dev> <430272.patch.5a7caa466510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430272#discussion_r2249099063
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eo/eon/package.nix b/pkgs/by-name/eo/eon/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-oaYykh2NtGPlDq5JSuCMaKmD65b1xZbeuGUDZD/STD0=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A simple and friendly config format";

```suggestion
    description = "Simple and friendly config format";
```
