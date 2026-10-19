From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:08:25 +0000
Message-ID: <519608.rc4318888345@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318888345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    done
> +
> +    # ELECTRON_FORCE_IS_PACKAGED: undocumented but verified in Electron
> +    # source (presence check in App::IsPackaged) and used by several nixpkgs
> +    # packages. Without it `electron <app>` reports isPackaged=false, which
> +    # auto-opens devtools and skips the production CSP. If Electron ever
> +    # drops the variable, gate those upstream on execPath instead.
> +    # USE_SYSTEM_7ZA makes 7zip-bin return bare "7za"; p7zip is on PATH.

```suggestion
```
