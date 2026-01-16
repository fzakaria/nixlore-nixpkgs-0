From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:26:46 +0000
Message-ID: <480103.rc2698719582@nixpkgs.nixlore.dev>
In-Reply-To: <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev> <480103.patch.c1e6f51410c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2698719582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
> @@ -1,176 +1,181 @@
> [...]
> +    ln -s $out/bin/{${pname},${appname}}
> +
> +    # Provide desktop integration files
> +    ln -s {${unwrapped},$out}/share
> +  '';
> +
> +  deployPath = "$HOME/.local/share/${pname}";
> +  storePathFile = "${deployPath}/opt/${appname}/.store-path";

```suggestion
  storePathFile = "${deployPath}/opt/PixInsight/.store-path";
```
