From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildgrid: init at 0.8.11
Date: Mon, 28 Sep 2026 13:12:07 +0000
Message-ID: <528618.rc4122532093@nixpkgs.nixlore.dev>
In-Reply-To: <528618.patch.e6f5f8031650@nixpkgs.nixlore.dev>
References: <528618@nixpkgs.nixlore.dev> <528618.patch.e6f5f8031650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528618#discussion_r4122532093
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildgrid/package.nix b/pkgs/by-name/bu/buildgrid/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +  doCheck = true;
> +  doInstallCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A remote execution service, implementing Google's REAPI and RWAPI.";
> +    homepage = "https://gitlab.com/BuildGrid/buildgrid";

```suggestion
    homepage = "https://buildgrid.build/";
```
