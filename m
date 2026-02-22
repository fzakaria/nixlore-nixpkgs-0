From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update
Date: Sun, 22 Feb 2026 21:22:56 +0000
Message-ID: <493095.rc2838523936@nixpkgs.nixlore.dev>
In-Reply-To: <493095.rc2838453536@nixpkgs.nixlore.dev>
References: <493095@nixpkgs.nixlore.dev> <493095.rc2838453536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493095#discussion_r2838523936
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch
> @@ -40,21 +40,21 @@ index 4fae9ef..5127eff 100644
> [...]
>   function init(path) {
> -     let schemaSource = GioSSS.get_default();
> --    let schemaGtk = schemaSource.lookup(Enums.SCHEMA_GTK, true);
> +     const schemaSource = GioSSS.get_default();
> +-    const schemaGtk = schemaSource.lookup(Enums.SCHEMA_GTK, true);
>  +    const schemaSourceGtk = Gio.SettingsSchemaSource.new_from_directory('@gtk3_gsettings_path@', Gio.SettingsSchemaSource.get_default(), true);
>  +    let schemaGtk = schemaSourceGtk.lookup(Enums.SCHEMA_GTK, true);
>  +    console.log('schemaGtk: ' + schemaGtk);

Sure thing, it's now removed.
