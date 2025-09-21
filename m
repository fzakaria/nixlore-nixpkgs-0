From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaookctl: init at 0-unstable-2025-08-25
Date: Sun, 21 Sep 2025 10:39:44 +0000
Message-ID: <441498.rc2366169201@nixpkgs.nixlore.dev>
In-Reply-To: <441498.patch.2445df419818@nixpkgs.nixlore.dev>
References: <441498@nixpkgs.nixlore.dev> <441498.patch.2445df419818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441498#discussion_r2366169201
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    homepage = "https://gitlab.com/yaook/yaookctl";
> +    description = "Toolbox for interacting with Yaook clusters";
> +    license = lib.licenses.mit;
> +    mainProgram = "yaookctl";
> +    maintainers = with lib.maintainers; [ lykos153 ];
> +  };
> +

```suggestion
```
