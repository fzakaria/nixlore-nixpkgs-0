From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Thu, 04 Dec 2025 11:20:22 +0000
Message-ID: <467783.c3611659066@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3611659066
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I managed to do this workaround which is launching like this:
```
XDG_DATA_DIRS=/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51:$XDG_DATA_DIRS freecad
```

Replicating the workaround from: https://github.com/NixOS/nixpkgs/issues/466563

Not sure if this can be fixed on the FreeCAD level or it's a more widespread Gnome or NixOS issue.
