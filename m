From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirimoto: init at 4.6.3
Date: Mon, 09 Mar 2026 22:48:53 +0000
Message-ID: <494042.rc2908337801@nixpkgs.nixlore.dev>
In-Reply-To: <494042.patch.07c75570f2b8@nixpkgs.nixlore.dev>
References: <494042@nixpkgs.nixlore.dev> <494042.patch.07c75570f2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494042#discussion_r2908337801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirimoto/package.nix b/pkgs/by-name/ki/kirimoto/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +in
> +appimageTools.wrapType2 rec {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +

```suggestion
```
