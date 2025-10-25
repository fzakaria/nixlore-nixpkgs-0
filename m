From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedoc: init at 0.2.8
Date: Sat, 25 Oct 2025 09:12:00 +0000
Message-ID: <453352.rc2462682843@nixpkgs.nixlore.dev>
In-Reply-To: <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev> <453352.patch.7729ef2cb3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352#discussion_r2462682843
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedoc/package.nix b/pkgs/by-name/de/dedoc/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-NrHWr+uaCxXBUy+DWO9XlAESchXuArLIbpvlua8rB+g=";
> +
> +  meta = {
> +    description = "Terminal based viewer for DevDocs";
> +    homepage = "https://github.com/toiletbril/dedoc";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
