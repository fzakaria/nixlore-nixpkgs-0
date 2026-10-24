From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rom: init at 0.3.1
Date: Sat, 24 Oct 2026 18:52:32 +0000
Message-ID: <578391.rc4368131392@nixpkgs.nixlore.dev>
In-Reply-To: <578391.patch.4c188743c599@nixpkgs.nixlore.dev>
References: <578391@nixpkgs.nixlore.dev> <578391.patch.4c188743c599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578391#discussion_r4368131392
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-92cikSkMicuSv8eK7J6J8BEnjnxKNQmKtVCS5OPGyhM=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A flamboyant output monitor for the Nix build tool";

```suggestion
    description = "Flamboyant output monitor for the Nix build tool";
```

iirc Nixpkgs guidelines state you should avoid indefinite articles.
