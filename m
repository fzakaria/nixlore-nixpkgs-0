From: "hubslade" <hubslade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Sat, 13 Dec 2025 01:25:49 +0000
Message-ID: <467783.c3648708206@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3648708206
X-GitHub-Login: hubslade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone using home-manager is looking for a workaround.

```
  home.sessionVariables = {
    # Make GTK3 file-chooser settings discoverable
    GSETTINGS_SCHEMA_DIR ="${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}/glib-2.0/schemas";
  };
```

Afterwards I can use freecad from the terminal without crashing.
