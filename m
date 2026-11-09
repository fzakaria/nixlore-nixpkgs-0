From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Mon, 09 Nov 2026 20:37:33 +0000
Message-ID: <481455.rc4517696268@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4517696268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = {
> +    description = "CalDAV task manager for power users";
> +    homepage = "https://codeberg.org/trougnouf/cfait";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ geoffreyfrogeye ];
> +    mainProgram = "cfait";
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
what buildRustPackage defaults to IIRC
