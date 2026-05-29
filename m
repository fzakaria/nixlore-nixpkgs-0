From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyricspot: init at 2.0.0
Date: Fri, 29 May 2026 21:03:12 +0000
Message-ID: <523977.rc3326909427@nixpkgs.nixlore.dev>
In-Reply-To: <523977.patch.ff928226bc70@nixpkgs.nixlore.dev>
References: <523977@nixpkgs.nixlore.dev> <523977.patch.ff928226bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523977#discussion_r3326909427
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyricspot/package.nix b/pkgs/by-name/ly/lyricspot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +          playerctl
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/vlensys/lyricspot";
> +    description = "good old live synced lyrics in ur terminal!";

```suggestion
    description = "Good old live synced lyrics in your terminal";
```
