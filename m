From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Wed, 31 Dec 2025 11:18:40 +0000
Message-ID: <467783.c3702008467@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3702008467
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hubslade, unfortunately, your workaround does not work for me. 
and yes, I'm also affected

only `XDG_DATA_DIRS="$(realpath $(nix eval --raw nixpkgs#gtk3)/share/gsettings-schemas/*):$XDG_DATA_DIRS" freecad` works
