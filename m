From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wayfire: 0.9.0 -> 0.10.0
Date: Mon, 10 Nov 2025 06:52:54 +0000
Message-ID: <460056.c3509720832@nixpkgs.nixlore.dev>
In-Reply-To: <460056@nixpkgs.nixlore.dev>
References: <460056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460056#issuecomment-3509720832
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pixdecor crashing wayfire can be fixed by adding this to your configuration:
> ```nix
> environment.variables = {
>     GSETTINGS_SCHEMA_DIR="${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";
> }; 
> ```

That explains why it worked for me. I use a bunch of gnome services and one of them must already pull in the glib schemas.
