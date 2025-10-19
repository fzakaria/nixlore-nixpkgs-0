From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.fsrs-helper: init at 24.06.3
Date: Sun, 19 Oct 2025 07:33:54 +0000
Message-ID: <453357.rc2442806437@nixpkgs.nixlore.dev>
In-Reply-To: <453357@nixpkgs.nixlore.dev>
References: <453357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453357#discussion_r2442806437
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/fsrs-helper/default.nix b/pkgs/games/anki/addons/fsrs-helper/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "open-spaced-repetition";
> +    repo = "fsrs4anki-helper";
> +    rev = finalAttrs.version;
> +    hash = "sha256-QoCk+Ppao9oYCJvRleKPmBUivdx9O7oN+HfKbu79CBQ=";
> +  };
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "An Anki add-on that supports Postpone & Advance & Load Balance & Easy Days & Disperse Siblings & Flatten";

```suggestion
    description = "Anki add-on that supports Postpone & Advance & Load Balance & Easy Days & Disperse Siblings & Flatten";
```
