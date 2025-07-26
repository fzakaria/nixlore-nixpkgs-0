From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-toggle-popup: init at 0.4.2
Date: Sat, 26 Jul 2025 08:14:03 +0000
Message-ID: <428294.rc2232789075@nixpkgs.nixlore.dev>
In-Reply-To: <428294.patch.55c52f46441f@nixpkgs.nixlore.dev>
References: <428294@nixpkgs.nixlore.dev> <428294.patch.55c52f46441f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428294#discussion_r2232789075
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1057,6 +1057,25 @@ in
> [...]
> +      owner = "loichyan";
> +      repo = "tmux-toggle-popup";
> +      tag = "v${version}";
> +      hash = "sha256-GvoqiQlIm9F8OEOLigaVQdCPOe0/qWgRiwWljOPLPl8=";
> +    };
> +    meta = with lib; {
> +      homepage = "https://github.com/loichyan/tmux-toggle-popup";
> +      description = "A handy plugin to create toggleable popups ";

```suggestion
      description = "Handy plugin to create toggleable popups";
```
