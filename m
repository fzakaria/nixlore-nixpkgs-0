From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: crash on STL export
Date: Tue, 19 May 2026 20:24:24 +0000
Message-ID: <520125.c4491735746@nixpkgs.nixlore.dev>
In-Reply-To: <520125@nixpkgs.nixlore.dev>
References: <520125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520125#issuecomment-4491735746
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as you are on GNOME, I highly suspect this is due to an issue plaguing Qt-based applications on GTK-powered systems.
Can you check if this still results in a failure? 
`XDG_DATA_DIRS="$(realpath /run/current-system/sw/share/gsettings-schemas/gtk+3-*/):$XDG_DATA_DIRS" freecad`
