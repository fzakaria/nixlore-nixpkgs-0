From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] timeular: 6.9.1 -> 6.9.5, rename to early
Date: Sun, 31 May 2026 14:38:42 +0000
Message-ID: <525187.rc3330371971@nixpkgs.nixlore.dev>
In-Reply-To: <525187@nixpkgs.nixlore.dev>
References: <525187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525187#discussion_r3330371971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/early/package.nix b/pkgs/by-name/ea/early/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      mainProgram = "early";
> +    };
> +  };
> +
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = pname;
> +  version = version;

```suggestion
  inherit pname version;
```
