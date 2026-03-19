From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autoswitch virtualenv init
Date: Thu, 19 Mar 2026 12:14:30 +0000
Message-ID: <501136.rc2959650534@nixpkgs.nixlore.dev>
In-Reply-To: <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
References: <501136@nixpkgs.nixlore.dev> <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501136#discussion_r2959650534
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoswitch-virtualenv/package.nix b/pkgs/by-name/au/autoswitch-virtualenv/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --replace "/usr/bin/stat" "${pkgs.coreutils}/bin/stat" \
> +      --replace "/bin/rm" "${pkgs.coreutils}/bin/rm" \
> +      --replace "/bin/ls" "${pkgs.coreutils}/bin/ls" \
> +      --replace "/bin/mkdir" "${pkgs.coreutils}/bin/mkdir"
> +  '';
> +
> +  meta = {
> +    description = "A simple and quick ZSH plugin that switches python virtualenvs automatically as you move between directories.";

```suggestion
    description = "ZSH plugin that switches python virtualenvs automatically as you move between directories";
```
