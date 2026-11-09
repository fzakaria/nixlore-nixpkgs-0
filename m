From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavlink2rest: init at 1.1.1
Date: Mon, 09 Nov 2026 20:23:13 +0000
Message-ID: <583736.rc4517558759@nixpkgs.nixlore.dev>
In-Reply-To: <583736.patch.80dba68f2b3b@nixpkgs.nixlore.dev>
References: <583736@nixpkgs.nixlore.dev> <583736.patch.80dba68f2b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583736#discussion_r4517558759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mavlink2rest/package.nix b/pkgs/by-name/ma/mavlink2rest/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    fetchurl {
> +      url = "https://github.com/mavlink/mavlink2rest/releases/download/${finalAttrs.version}/mavlink2rest-${target}";
> +      hash = hashes.${target};
> +    };
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;

```suggestion
```
if those are no-ops, we still want to run them if we later add hooks there.
