From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notchbar: init at 0.0.3.2
Date: Tue, 27 Jan 2026 05:48:04 +0000
Message-ID: <459570.rc2730356091@nixpkgs.nixlore.dev>
In-Reply-To: <459570.patch.314ee497333d@nixpkgs.nixlore.dev>
References: <459570@nixpkgs.nixlore.dev> <459570.patch.314ee497333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459570#discussion_r2730356091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notchbar/package.nix b/pkgs/by-name/no/notchbar/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "notchbar";
> +  version = "0.0.3.2";
> +
> +  src = fetchzip {
> +    url = "https://github.com/navtoj/NotchBar/releases/download/${finalAttrs.version}/NotchBar.zip";
> +    sha256 = "sha256-Z/wFSqhL/QFRWbGlrSxJwLEZNtl+N7gcu7BkRgZ95MQ=";

```suggestion
    hash = "sha256-Z/wFSqhL/QFRWbGlrSxJwLEZNtl+N7gcu7BkRgZ95MQ=";
```
