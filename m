From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gtk-server: 2.4.6 -> 2.4.7, use GTK4, modernize
Date: Wed, 10 Jun 2026 00:00:35 +0000
Message-ID: <526095.rc3384585039@nixpkgs.nixlore.dev>
In-Reply-To: <526095.patch.ebc7fc9d0fbc@nixpkgs.nixlore.dev>
References: <526095@nixpkgs.nixlore.dev> <526095.patch.ebc7fc9d0fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526095#discussion_r3384585039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-server/package.nix b/pkgs/by-name/gt/gtk-server/package.nix
> @@ -24,21 +24,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  configureOptions = [ "--with-gtk3" ];
> -
>    meta = {
>      homepage = "http://www.gtk-server.org/";
>      description = "Gtk-server for interpreted GUI programming";
> +    changelog = "http://www.gtk-server.org/notes.txt";

```suggestion
    changelog = "https://www.gtk-server.org/notes.txt";
```
