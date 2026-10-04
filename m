From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd-lsp: 2026.08.03 -> 0.2.1-2026.09.28
Date: Sun, 04 Oct 2026 11:02:10 +0000
Message-ID: <567956.rc4177201919@nixpkgs.nixlore.dev>
In-Reply-To: <567956.patch.af6061dda6f0@nixpkgs.nixlore.dev>
References: <567956@nixpkgs.nixlore.dev> <567956.patch.af6061dda6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567956#discussion_r4177201919
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
> @@ -1,45 +1,64 @@
> [...]
> +      text = builtins.readFile ./update.bash;
> +    });
> +  };
>  
>    meta = {
>      description = "Language server implementation for systemd unit files made in Rust";
>      homepage = "https://github.com/JFryy/systemd-lsp";
> +    changelog = "https://github.com/JFryy/systemd-lsp/releases/tag/v${releaseDate}";

```suggestion
    changelog = "https://github.com/JFryy/systemd-lsp/releases/tag/${finalAttrs.src.tag}";
```
