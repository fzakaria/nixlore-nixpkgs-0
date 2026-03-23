From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calcli: init at 0.1.2
Date: Mon, 23 Mar 2026 07:23:40 +0000
Message-ID: <502158.rc2973303190@nixpkgs.nixlore.dev>
In-Reply-To: <502158.patch.dbfc3aab38ac@nixpkgs.nixlore.dev>
References: <502158@nixpkgs.nixlore.dev> <502158.patch.dbfc3aab38ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502158#discussion_r2973303190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Lightweight TUI scientific calculator with Vi-style keybindings";
> +    homepage = "https://github.com/Siphcy/calcli";
> +    license = lib.licenses.mit;
> +    maintainers = [ siphcy ];

```suggestion
    maintainers = with lib.maintainers; [ siphcy ];
```
